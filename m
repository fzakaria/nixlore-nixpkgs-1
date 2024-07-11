From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Thu, 11 Jul 2024 09:54:52 +0000
Message-ID: <325673.c2222513561@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2222513561
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative solution:

When I use `RAG_EMBEDDING_ENGINE="ollama"` and `RAG_EMBEDDING_MODEL="mxbai-embed-large:latest"` the web search seems to work ([as it skips the default sentence transformer usage for embedding](https://github.com/open-webui/open-webui/blob/eff736acd2e0bbbdd0eeca4cc209b216a1f23b6a/backend/apps/rag/main.py#L191-L204)):
![open-webui-web-search](https://github.com/NixOS/nixpkgs/assets/23645788/094793fc-29b9-4369-967d-97a2bf662924)

> Note: You need to `ollama pull mxbai-embed-large:latest` for the embedding to work
