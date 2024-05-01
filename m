From: "quag" <quag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gema: init at 2.0
Date: Wed, 01 May 2024 05:17:19 +0000
Message-ID: <308152.rc1585899099@nixpkgs.nixlore.dev>
In-Reply-To: <308152.rc1585868115@nixpkgs.nixlore.dev>
References: <308152@nixpkgs.nixlore.dev> <308152.rc1585868115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308152#discussion_r1585899099
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gema/package.nix b/pkgs/by-name/ge/gema/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gema";
> +  version = "2.0";
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/gema/code.git";

The performance impact makes sense. I've switched it from the fetchgit to fetchurl and build up the url using finalAttrs.

I initially fetched the git repo after pondering libxz and how the tarball doesn't have to match the source. But I imagine that's a nixpkgs wide change.
