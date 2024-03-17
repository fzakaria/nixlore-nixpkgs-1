From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 21:00:23 +0000
Message-ID: <295557.rc1527613791@nixpkgs.nixlore.dev>
In-Reply-To: <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527613791
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -29,188 +13,245 @@ let cross = if crossSystem != null
> [...]
> -      cp -d ${lib.getLib darwin.libtapi}/lib/libtapi* $out/lib
> +      cp -d ${getLib darwin.libtapi}/lib/libtapi* $out/lib
>  
> -      cp -rd ${pkgs.darwin.CF}/Library $out
> -      ${lib.optionalString stdenv.targetPlatform.isAarch64 ''
> -        cp -rd ${pkgs.darwin.libobjc}/lib/* $out/lib/
> -      ''}
> +      cp -rd ${getLib pkgs.darwin.CF}/Library $out

With both platforms no longer using the source-based CF, can this be dropped? It’s just the stubs now.  With both `pbzx` and `xar` being included, it should be possible to build CF in stage 1 of the stdenv bootstrap.

(I’m less certain about Libsystem since it comes with object files on x86_64-darlin. It might be worth keeping, and if the bootstrap can be made not to use it, then it can be dropped for the next bootstrap tools update.)
