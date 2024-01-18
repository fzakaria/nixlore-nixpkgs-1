From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Thu, 18 Jan 2024 14:15:07 +0000
Message-ID: <275448.rc1457502300@nixpkgs.nixlore.dev>
In-Reply-To: <275448.patch.1fa595ae855b@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev> <275448.patch.1fa595ae855b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#discussion_r1457502300
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama-webui/default.nix b/pkgs/tools/misc/ollama-webui/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  npmDepsHash = "sha256-SI2dPn1SwbGwl8093VBtcDsA2eHSxr3UUC+ta68w2t8=";
> +
> +  # We have to bake in the default URL it will use for ollama webserver here,
> +  # but it can be overriden in the UI later.
> +  PUBLIC_API_BASE_URL = "http://localhost:11434/api";
> +
> +  # The path '/ollama/api' will be redirected to the specified backend URL
> +  OLLAMA_API_BASE_URL = PUBLIC_API_BASE_URL;

the env var only seems to be set after the build has succeeded
https://github.com/ollama-webui/ollama-webui/blob/main/Dockerfile#L22
does the build fail without ?
if not, this is probably something that should be set in the service, not in the package.
