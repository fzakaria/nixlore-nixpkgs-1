From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbf: fix build on Darwin
Date: Wed, 27 Mar 2024 00:55:04 +0000
Message-ID: <298070.rc1540306329@nixpkgs.nixlore.dev>
In-Reply-To: <298070.rc1538233233@nixpkgs.nixlore.dev>
References: <298070@nixpkgs.nixlore.dev> <298070.rc1538233233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298070#discussion_r1540306329
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix
> @@ -18,6 +18,8 @@ buildPythonPackage rec {
>      hash = "sha256-MFEi1U0RNvrfDtV4HpvPgKTCibAh76z7Gnmj32IubYw=";
>    };
>  
> +  patches = lib.optional python.stdenv.isDarwin ./darwin.patch;
> +
>    propagatedBuildInputs = [
>      aenum
>    ];

Done.
