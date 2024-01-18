From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Thu, 18 Jan 2024 14:23:21 +0000
Message-ID: <275448.rc1457514716@nixpkgs.nixlore.dev>
In-Reply-To: <275448.rc1457509387@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev> <275448.rc1457509387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#discussion_r1457514716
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

just a bit more context on not providing an executable for a node package.
the main reason is that without several environment variable set, the binary is just not runnable. So most of the time you package the build directory and in the service you provide all the necessary to run it.

if you prefer to provide a binary, I respect your decision, in that case, you should probably use makeWrapper, you can look at jellyseerr for an example (you'll find many more if you don't like this particular one).
