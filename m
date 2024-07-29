From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cassandra-driver: drop nose dependency; modernize
Date: Mon, 29 Jul 2024 16:56:06 +0000
Message-ID: <330760.rc1695558058@nixpkgs.nixlore.dev>
In-Reply-To: <330760.rc1695013070@nixpkgs.nixlore.dev>
References: <330760@nixpkgs.nixlore.dev> <330760.rc1695013070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330760#discussion_r1695558058
X-GitHub-Login: pyrox0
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

Since I decided to add the other suggested patches, added this patch as well. Testing the package now.
