From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: revert Darwin reproducibility fixes
Date: Wed, 16 Apr 2025 16:16:44 +0000
Message-ID: <399244.rc2047283396@nixpkgs.nixlore.dev>
In-Reply-To: <399244.patch.bef0e9644eab@nixpkgs.nixlore.dev>
References: <399244@nixpkgs.nixlore.dev> <399244.patch.bef0e9644eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399244#discussion_r2047283396
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -50,9 +50,7 @@ stdenv.mkDerivation rec {
>      automake
>    ];
>  
> -  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    export LDFLAGS="$LDFLAGS -Wl,-no_uuid -Wl,-install_name,@rpath/libjemalloc.2.dylib";
> -  '';
> +  preConfigure = "";

nit: Can you open a `staging` PR to drop this after?
