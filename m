From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Thu, 16 Jan 2025 21:01:22 +0000
Message-ID: <365718.rc1919190577@nixpkgs.nixlore.dev>
In-Reply-To: <365718.rc1897404478@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev> <365718.rc1897404478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#discussion_r1919190577
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -191,20 +187,13 @@ goBuild {
> [...]
>  
> -  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> -    # copy libggml_*.so and runners into lib
> -    # https://github.com/ollama/ollama/blob/v0.4.4/llama/make/gpu.make#L90
> -    mkdir -p $out/lib
> -    cp -r dist/*/lib/* $out/lib/
> -  '';
> -

yes, why was it removed. It seems to have resulted in my CPU being used and not my GPU even when GPU is detected.
