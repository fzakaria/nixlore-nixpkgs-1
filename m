From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Tue, 29 Jul 2025 17:23:50 +0000
Message-ID: <402103.rc2240498588@nixpkgs.nixlore.dev>
In-Reply-To: <402103.rc2239562077@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev> <402103.rc2239562077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#discussion_r2240498588
X-GitHub-Login: quantenzitrone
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

I had a huge confusion, because normally this could just be `stdenv.cc` due to splicing selecting the correct attribute.
However this is not the case because `stdenv.cc` is a dependency of `stdenv`, so it is "one up" meaning `pkgsBuildHost.stdenv.cc` is hosted on the buildPlatform of libx11s buildPlatform and targeted on libx11s buildPlatform,  aka an offset of (-2, -1).
Since we are not bootstrapping here, this is the same as `pkgsBuildBuild` (offset (-1,-1)).
At least that is how I understand it. Maybe that is not fully accurate.
Emily had to explain this to me on matrix very lengthily.

I guess we can use `buildPackages`, but i think these names are terribly confusing since they don't accurately portray what is going on.
