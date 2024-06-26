From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbf: fix build on Darwin
Date: Wed, 26 Jun 2024 00:18:04 +0000
Message-ID: <298070.rc1653765565@nixpkgs.nixlore.dev>
In-Reply-To: <298070.patch.4fdfab043877@nixpkgs.nixlore.dev>
References: <298070@nixpkgs.nixlore.dev> <298070.patch.4fdfab043877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298070#discussion_r1653765565
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix
> @@ -19,10 +19,15 @@ buildPythonPackage rec {
>      hash = "sha256-MFEi1U0RNvrfDtV4HpvPgKTCibAh76z7Gnmj32IubYw=";
>    };
>  
> +  # Workaround for https://github.com/ethanfurman/dbf/issues/48
> +  patches = lib.optional python.stdenv.isDarwin ./darwin.patch;

I'm uncertain of this, but since you have the `skipIf` in the patch, would it be better if you applied the patch unconditionally?
