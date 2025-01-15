From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Wed, 15 Jan 2025 01:55:38 +0000
Message-ID: <365718.rc1915845552@nixpkgs.nixlore.dev>
In-Reply-To: <365718.patch.be7b92e97dac@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev> <365718.patch.be7b92e97dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#discussion_r1915845552
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -186,25 +184,28 @@ goBuild {
> [...]
> -  '';
> -
> -  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> -    # copy libggml_*.so and runners into lib
> -    # https://github.com/ollama/ollama/blob/v0.4.4/llama/make/gpu.make#L90
> -    mkdir -p $out/lib
> -    cp -r dist/*/lib/* $out/lib/
> -  '';

I think this might be the problem? I'm going to some messing around
