From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.neo: drop nose dependency
Date: Mon, 29 Jul 2024 17:22:17 +0000
Message-ID: <330882.rc1695593412@nixpkgs.nixlore.dev>
In-Reply-To: <330882.patch.3dea5add9d5c@nixpkgs.nixlore.dev>
References: <330882@nixpkgs.nixlore.dev> <330882.patch.3dea5add9d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330882#discussion_r1695593412
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neo/default.nix b/pkgs/development/python-modules/neo/default.nix
> @@ -30,11 +31,16 @@ buildPythonPackage rec {
> [...]
> +    pillow
> +  ];
>  
> -  checkPhase = ''
> -    nosetests --exclude=iotest
> -  '';
> +  disabledTestPaths = [
> +    "neo/test/iotest/test_plexon2io.py"

Can you add comments describing why these tests are disabled?
