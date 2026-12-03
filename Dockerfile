FROM node:22-slim

WORKDIR /app

COPY package*.json ./
RUN npm ci 
COPY . .

RUN useradd --create-home appuser && chown -R appuser:appuser /app
USER appuser

EXPOSE 3000

CMD ["npm","start"]