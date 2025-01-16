From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 20:00:35 +0000
Message-ID: <373234.rc1919130465@nixpkgs.nixlore.dev>
In-Reply-To: <373234.patch.8b67d6d77a43@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.patch.8b67d6d77a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1919130465
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,6 +199,13 @@ goBuild {
> [...]
>      '';
>  
> +  postInstall = lib.optionalString (stdenv.hostPlatform.isx86 || enableRocm || enableCuda) ''
> +    # copy libggml_*.so and runners into lib
> +    # https://github.com/ollama/ollama/blob/v0.4.4/llama/make/gpu.make#L90
> +    mkdir -p $out/lib
> +    cp -r dist/*/lib/* $out/lib/
> +  '';

I think this is correct now, but I want to know @lunnova's thoughts. My previous suggestion on this (replacing the condition with `(enableRocm || enableCuda)`) turned out to be wrong, as @lunnova helpfully pointed out last time.
