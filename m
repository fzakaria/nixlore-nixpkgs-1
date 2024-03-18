From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Mon, 18 Mar 2024 18:22:10 +0000
Message-ID: <295557.rc1529046179@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1527495184@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1527495184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1529046179
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -29,188 +13,243 @@ let cross = if crossSystem != null
> [...]
> +        fi
> +      done
> +
>        mkdir $out/on-server
> -      dumpnar $out/pack | ${xz}/bin/xz > $out/on-server/bootstrap-tools.nar.xz
> +      cp -r unpack $out
> +
> +      XZ_OPT="-9 -T $NIX_BUILD_CORES" tar cvJf $out/on-server/bootstrap-tools.tar.xz \

so this is due running the following on each dylib

https://github.com/NixOS/nixpkgs/blob/70d7abc09c7bc6264ca3927db0e2eb03d94346e9/pkgs/stdenv/darwin/patch-bootstrap-tools-next.sh#L8-L19

i believe the absolute path is required for linking / loading the libraries, so any library we link to in the build needs to contain an absolute path.
