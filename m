From: "pmeinhold" <pmeinhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Mon, 17 Mar 2025 09:06:07 +0000
Message-ID: <374527.rc1998271963@nixpkgs.nixlore.dev>
In-Reply-To: <374527.rc1996759347@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.rc1996759347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1998271963
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-soplex/package.nix b/pkgs/by-name/sc/scipopt-soplex/package.nix
> @@ -18,12 +22,20 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  buildInputs = [

Yes, all these are optional but it is a good default to build with these packages in my opinion. At least I would expect to get the fully featured LP solver when building/installing this package.

- `boost` is needed to get the SoPlex binary
- `zlib` is needed to read gzipped problem files
- `gmp` is needed for SoPlex to be an "exact rational solver"
- `mpfr` is needed for arbitrary precision with "correct rounding" I guess, and yes, only once :D
