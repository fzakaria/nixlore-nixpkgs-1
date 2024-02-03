From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 03 Feb 2024 13:24:27 +0000
Message-ID: <282133.rc1477064958@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1460542112@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1460542112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1477064958
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fastcap";
> +  version = "2.0-18Sep92";
> +
> +  src = fetchzip {
> +    url = "http://www.rle.mit.edu/cpg/codes/fastcap-${version}.tgz";

1. `finalAttrs` design pattern is not ad-hoc. It is precisely an application of Y Combinator.
2. The `finalAttrs` design pattern can be applied in any instance of `mkDerivation`, therefore it is very "uniform".

That being said, `finalAttrs` and `rec` are both allowed in Nixpkgs - besides personal opinions and technical merits of each approach.
