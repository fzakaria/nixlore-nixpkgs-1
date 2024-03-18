From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Mon, 18 Mar 2024 01:33:14 +0000
Message-ID: <295557.rc1527675063@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1527613791@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1527613791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527675063
X-GitHub-Login: ghost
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

ok -- was able to remove `pkgs.darwin.CF` and `pkgs.darwin.libobjc`. ran aarhc64 and x64 bootstraps to stage2. updated the tests to remove the CF test.
