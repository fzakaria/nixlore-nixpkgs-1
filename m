From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Tue, 23 Jan 2024 19:53:21 +0000
Message-ID: <275448.rc1463918084@nixpkgs.nixlore.dev>
In-Reply-To: <275448.rc1457509387@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev> <275448.rc1457509387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#discussion_r1463918084
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama-webui/default.nix b/pkgs/tools/misc/ollama-webui/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # The path '/ollama/api' will be redirected to the specified backend URL
> +  OLLAMA_API_BASE_URL = PUBLIC_API_BASE_URL;
> +  # "npm run build" creates a static page in the "build" folder.
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp -R ./build/. $out/lib
> +
> +    mkdir -p $out/bin

> second point and this is entirely optional.
> rather than making a complety separate service for ollama-webui, how about including it in the original ollama service.
> I don't think it makes sense to have ollama-webui as a standalone for now.
> (you can take inspiration in the lemmy module for what we did if you find stuff that you like).

Since `ollama-webui` is a community project and not officially associated with `ollama` (see the top of [their README.md](https://github.com/ollama-webui/ollama-webui)), I tend to think it does not make sense to have the `ollama-webui` service live under `ollama` as `ollama.ui` or `ollama.web-ui`.

There are a bunch of other frontends that people might want to use with the `ollama` service, such as `oterm`.
