From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] top-level/all-packages: misc changes to support native FreeBSD
Date: Wed, 15 May 2024 08:15:56 +0000
Message-ID: <311789.rc1601167922@nixpkgs.nixlore.dev>
In-Reply-To: <311789.patch.6b39c14f0ff8@nixpkgs.nixlore.dev>
References: <311789@nixpkgs.nixlore.dev> <311789.patch.6b39c14f0ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311789#discussion_r1601167922
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1146,17 +1147,18 @@ with pkgs;
> [...]
>                fetchurl = stdenv.fetchurlBoot;
>                inherit perl;
>                xz = buildPackages.xz.override { fetchurl = stdenv.fetchurlBoot; };
> -              gmp = null;
> +              gmpSupport = false;
>                aclSupport = false;
>                attrSupport = false;
> +              autoreconfHook = null;

Setting inputs to null like this can be very confusing, and is something we're trying to phase out.  There's a comment that says it's only needed here on Cygwin, so maybe we could only conditionally add it to nativeBuildInputs in that case.
