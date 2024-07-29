From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cassandra-driver: drop nose dependency; modernize
Date: Mon, 29 Jul 2024 10:55:20 +0000
Message-ID: <330760.rc1695013070@nixpkgs.nixlore.dev>
In-Reply-To: <330760.patch.b31a6e472df5@nixpkgs.nixlore.dev>
References: <330760@nixpkgs.nixlore.dev> <330760.patch.b31a6e472df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330760#discussion_r1695013070
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -40,27 +38,35 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace 'geomet>=0.1,<0.3' 'geomet'
> +      --replace-fail 'geomet>=0.1,<0.3' 'geomet'
> +    substituteInPlace tests/unit/test_response_future.py \
> +      --replace-fail "assertRaisesRegexp" "assertRaisesRegex"

FWIW, already upstream: https://github.com/datastax/python-driver/commit/622523b83971e8a181eb4853b7d877420c0351ef (but this is shorter than the patch declaration would be anyway).
