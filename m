From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Wed, 10 Jul 2024 17:56:57 +0000
Message-ID: <325673.c2221123880@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2221123880
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @martin-frbg

Here are some instructions on how to reproduce the problem, hope this helps. Let me know if you are stuck at any point.

@drupol @luochen1990 FYI

Just a few notes first:
- While i was preparing instructions i noticed that there is a HTTP 400 during POST /api/task/query/completions that fails right before the search is done, not sure if that is relevant or not, but i thought i would mention it. Looking back at the previous logs i see this HTTP 400 call in this thread, so it was just easy to miss.

  snip of HTTP 400
```
INFO:     127.0.0.1:60434 - "GET /static/favicon.png HTTP/1.1" 200 OK
INFO:     127.0.0.1:60450 - "GET /user.png HTTP/1.1" 200 OK
INFO:     127.0.0.1:60412 - "GET /api/v1/chats/ HTTP/1.1" 200 OK
INFO:     127.0.0.1:60426 - "GET /api/v1/users/user/settings HTTP/1.1" 200 OK
INFO:     127.0.0.1:60420 - "GET /ollama/api/version HTTP/1.1" 200 OK
INFO:     127.0.0.1:60474 - "POST /api/v1/chats/new HTTP/1.1" 200 OK
INFO:     127.0.0.1:60474 - "GET /api/v1/chats/ HTTP/1.1" 200 OK
INFO:apps.ollama.main:url: https://my-ollama-server
INFO:     127.0.0.1:60474 - "POST /ollama/api/chat HTTP/1.1" 200 OK
INFO:     127.0.0.1:60474 - "POST /api/chat/completed HTTP/1.1" 200 OK
INFO:     127.0.0.1:60474 - "POST /api/v1/chats/5e7ee6c4-4296-4898-b53b-6c6e92331f0e HTTP/1.1" 200 OK
INFO:     127.0.0.1:60474 - "GET /api/v1/chats/ HTTP/1.1" 200 OK
generate_title
llama3:latest
INFO:apps.ollama.main:url: https://my-ollama-server
INFO:     127.0.0.1:60474 - "POST /api/task/title/completions HTTP/1.1" 200 OK
INFO:     127.0.0.1:60474 - "POST /api/v1/chats/5e7ee6c4-4296-4898-b53b-6c6e92331f0e HTTP/1.1" 200 OK
INFO:     127.0.0.1:60474 - "GET /api/v1/chats/ HTTP/1.1" 200 OK
INFO:     127.0.0.1:60474 - "GET /api/v1/chats/ HTTP/1.1" 200 OK
['rXDHIC6LGz6pISYIAAAH']
generate_search_query
INFO:     127.0.0.1:60474 - "POST /api/task/query/completions HTTP/1.1" 400 Bad Request
INFO:root:trying to web search with ('searxng', 'test')
INFO:apps.rag.main:store_data_in_vector_db [Document(page_content='Internet Speed Test | Fast.com\n\n\n\n\n\n\n\nPrivacy\n\n\nEnglish (US) \n\nBahasa ..............(rest of search body)
```
- Latest nixpkgs unstable build fails because of a build failure in tensorflow, so i run from a known working version found on https://www.nixhub.io/packages/open-webui `4284c2b73c8bce4b46a6adf23e16d9e2ec8da4bb#open-webui` which is `v0.3.7`
- I'm not experienced enough with nix development to provide a proper dev environment, so i am just providing a way to reproduce the issue.

With that said, this is how to reproduce the problem:
- Head over to https://nixos.org/download/ follow the instructions to get the Nix package manager installed - this will not mess with your existing package manager and packages, so in theory it should be harmless.
- When nix is installed, exit the shell and start a new one
- Below are the commands i used to get it started, modify the `SEARXNG_QUERY_URL` and `OLLAMA_BASE_URLS` to your own
```bash
mkdir open-webui-temp
cd open-webui-temp

export ANONYMIZED_TELEMETRY="false"
export DO_NOT_TRACK="true"
export ENABLE_RAG_WEB_SEARCH="true"
export SCARF_NO_ANALYTICS="true"
export HF_HOME="."
export STATIC_DIR="."
export DATA_DIR="."
export SENTENCE_TRANSFORMERS_HOME="."
export SEARXNG_QUERY_URL="https://my-searchx-server-here/search?q=<query>"
export RAG_WEB_SEARCH_ENGINE="searxng"
export OLLAMA_BASE_URLS="https://my-ollama-api-server-here"
export WEBUI_AUTH="false"

nix run github:nixos/nixpkgs/4284c2b73c8bce4b46a6adf23e16d9e2ec8da4bb#open-webui --experimental-features 'nix-command flakes' -- serve --host 0.0.0.0 --port 8321
```
- As long as the above environment variables is set i do not need to do any modifications in UI (tested on a clean running directory, i'm able to do normal chats with it)
- Select a model (i tested with llama3:latest, mistral:7b and dolphin-mistral:latest)
- Enable Web Search, type something. This causes the crash
![image](https://github.com/NixOS/nixpkgs/assets/79340822/de77e5b7-c81f-453e-8a91-8cdc3406d078)
