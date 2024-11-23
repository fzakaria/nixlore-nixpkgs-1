From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sat, 23 Nov 2024 18:07:55 +0000
Message-ID: <354969.rc1855242007@nixpkgs.nixlore.dev>
In-Reply-To: <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1855242007
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -180,10 +181,15 @@ goBuild {
> [...]
>      # build llama.cpp libraries for ollama
> -    go generate ./...
> +    make -j 5
> +  '';
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    # copy libggml_*.so and runners into lib
> +    # https://github.com/ollama/ollama/blob/v0.4.1/llama/make/gpu.make#L90

Maybe the link should be updated?

```suggestion
    # copy libggml_*.so and runners into lib
    # https://github.com/ollama/ollama/blob/v0.4.3/llama/make/gpu.make#L90
```
