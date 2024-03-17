From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 12:33:22 +0000
Message-ID: <295557.rc1527495184@nixpkgs.nixlore.dev>
In-Reply-To: <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527495184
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

Can you explain why we can't have everything in a single NAR? Nix unpacking everything for us seems convenient.
