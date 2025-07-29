From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Tue, 29 Jul 2025 11:55:14 +0000
Message-ID: <402103.rc2239562077@nixpkgs.nixlore.dev>
In-Reply-To: <402103.patch.34f8d0118fd9@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev> <402103.patch.34f8d0118fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#discussion_r2239562077
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://xorg/individual/lib/libX11-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-+gJvm7AST01sgI+a70BXqtZeezXY/0OVHO8Kvga7mpo=";
> +  };
> +
> +  strictDeps = true;
> +
> +  depsBuildBuild = [ pkgsBuildHost.stdenv.cc ];

Can we leave this as buildPackages?  It's just much more common for us to write `buildPackages.stdenv.cc` than `pkgsBuildHost.stdenv.cc` — the latter looks a bit weird juxtaposed with `depsBuildBuild` even though it's correct.
