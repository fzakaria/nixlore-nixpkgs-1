From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 13:03:32 +0000
Message-ID: <295557.rc1527503402@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1527495184@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1527495184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527503402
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

https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1522944429

using a single NAR requires twice as much space as the file is decompressed, then copied and patched. we can not patch in place as nix decompresses and expands the archive into the nix store. when we are in control of decompressing and expanding we can do the patch in place.

adding the tools needed to unpack doesn't add much to the complexity so i opted to do the patch in place and save 200M of disk and an extra copy operation.
