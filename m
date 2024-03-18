From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Mon, 18 Mar 2024 18:02:07 +0000
Message-ID: <295557.rc1529021627@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1527495184@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1527495184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1529021627
X-GitHub-Login: toonn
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

The fixups you mention, why do those need absolute paths? I assume that's the reason they can only happen after unpacking?
