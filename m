From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: unbreak cuda
Date: Wed, 13 Mar 2024 22:29:33 +0000
Message-ID: <295653.rc1523986413@nixpkgs.nixlore.dev>
In-Reply-To: <295653.rc1523849284@nixpkgs.nixlore.dev>
References: <295653@nixpkgs.nixlore.dev> <295653.rc1523849284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295653#discussion_r1523986413
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -104,6 +112,13 @@ in buildPythonPackage rec {
>      "numba"
>    ];
>  
> +  passthru.testers.cuda-detect =

Because a successful build of this derivation does not indicate a passing test. This derivation builds a script that can be run outside the sandbox to perform the test.

Here's a relevant conversation, and it would really great to get some inputs from you: https://matrix.to/#/%23cuda%3Anixos.org/%24Uf81HxHEutaiFClu7LOCY-FiWg6DkO-KPxSlTP-inWQ?via=someonex.net&via=matrix.org&via=nixos.dev&via=amber.tel
