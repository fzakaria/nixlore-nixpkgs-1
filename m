From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.5.3 -> 0.5.4
Date: Sun, 12 Jan 2025 15:24:20 +0000
Message-ID: <371098.c2585776352@nixpkgs.nixlore.dev>
In-Reply-To: <371098@nixpkgs.nixlore.dev>
References: <371098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371098#issuecomment-2585776352
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got an open-webui setup like the following

{ config, ... }:

{
  services.open-webui = {
    enable = true;
    environment = {
      OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
      # # Disable authentication
      # WEBUI_AUTH = "False";
      # web search
      TASK_MODEL = "mistral-nemo";
      ENABLE_RAG_WEB_SEARCH = "True";
      ENABLE_SEARCH_QUERY = "True";
      ENABLE_RAG_LOCAL_WEB_FETCH = "True";
      RAG_WEB_SEARCH_ENGINE = "searxng";
      RAG_WEB_SEARCH_RESULT_COUNT = "10";
      RAG_WEB_SEARCH_CONCURRENT_REQUESTS = "10";
      SEARXNG_QUERY_URL = "http://localhost:8889/search?q=<query>";

      # RAG
      RAG_TOP_K = "10";
      RAG_EMBEDDING_ENGINE = "ollama";
      RAG_EMBEDDING_MODEL = "bge-m3";
      RAG_RERANKING_MODEL = "paraphrase-multilingual";
      CHUNK_SIZE = "8000"; # default 1500
      ENABLE_RAG_HYBRID_SEARCH = "True";

      AUDIO_STT_ENGINE = "openai";
    };
  };

  services.caddy.virtualHosts = {
    "owu.megzari.com" = {
      extraConfig = ''
        import security_headers
        reverse_proxy 127.0.0.1:${toString config.services.open-webui.port}
      '';
    };
  };
}

I've started getting an error like

 thlib.py:1406 in expanduser                                          >
]: │                                                                      >
]: │   1403 │   │   │   self._tail and self._tail[0][:1] == '~'):         >
]: │   1404 │   │   │   homedir = self._flavour.expanduser(self._tail[0]) >
]: │   1405 │   │   │   if homedir[:1] == "~":                            >
]: │ ❱ 1406 │   │   │   │   raise RuntimeError("Could not determine home d>
]: │   1407 │   │   │   drv, root, tail = self._parse_path(homedir)       >
]: │   1408 │   │   │   return self._from_parsed_parts(drv, root, tail + s>
]: │   1409                                                               >
]: │                                                                      >
]: │ ╭───────── locals ─────────╮                                         >
]: │ │ homedir = '~'            │                                         >
]: │ │    self = PosixPath('~') │                                         >
]: │ ╰──────────────────────────╯                                         >
]: ╰──────────────────────────────────────────────────────────────────────>
]: RuntimeError: Could not determine home directory.
webui.service: Main process exited, code=exited, status=1/FAILURE

It looks like open-webui is trying to download a model into my home.

Did anything change ?
Should we set home to stateDir ?

Just bringing this here for discussion
