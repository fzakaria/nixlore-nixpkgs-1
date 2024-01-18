From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Thu, 18 Jan 2024 14:19:58 +0000
Message-ID: <275448.rc1457509387@nixpkgs.nixlore.dev>
In-Reply-To: <275448.patch.1fa595ae855b@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev> <275448.patch.1fa595ae855b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#discussion_r1457509387
X-GitHub-Login: happysalada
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

you don't need those last instructions.
I could be wrong, but if this is a standard node project, you just need to package the build directory
then in the service you can use node directly to just run the build directory
here are some reference of how we did this with lemmy
https://github.com/NixOS/nixpkgs/blob/aa5d1d03b1981f0968e3fdd0cd376c0a06fcaeef/pkgs/servers/web-apps/lemmy/ui.nix#L35
https://github.com/NixOS/nixpkgs/blob/aa5d1d03b1981f0968e3fdd0cd376c0a06fcaeef/nixos/modules/services/web-apps/lemmy.nix#L4

second point and this is entirely optional.
rather than making a complety separate service for ollama-webui, how about including it in the original ollama service.
I don't think it makes sense to have ollama-webui as a standalone for now.
(you can take inspiration in the lemmy module for what we did if you find stuff that you like).
