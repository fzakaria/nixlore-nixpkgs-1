From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: fix static build (fixes nixStatic)
Date: Sun, 18 Aug 2024 11:27:14 +0000
Message-ID: <335458.rc1720955033@nixpkgs.nixlore.dev>
In-Reply-To: <335458.patch.42132a8867df@nixpkgs.nixlore.dev>
References: <335458@nixpkgs.nixlore.dev> <335458.patch.42132a8867df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335458#discussion_r1720955033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    # bin/psl-make-dafsa brings a large runtime closure through python3
> -  outputs = [ "bin" "out" "dev" ];
> +  outputs = lib.optional (!stdenv.hostPlatform.isStatic) "bin" ++ [ "out" "dev" ];

This is not great as the default output for static is now a different one.
