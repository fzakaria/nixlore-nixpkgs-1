From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.neo: drop nose dependency
Date: Tue, 30 Jul 2024 04:25:27 +0000
Message-ID: <330882.rc1696273868@nixpkgs.nixlore.dev>
In-Reply-To: <330882.patch.3dea5add9d5c@nixpkgs.nixlore.dev>
References: <330882@nixpkgs.nixlore.dev> <330882.patch.3dea5add9d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330882#discussion_r1696273868
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neo/default.nix b/pkgs/development/python-modules/neo/default.nix
> @@ -30,11 +31,18 @@ buildPythonPackage rec {
> [...]
> +    pillow
> +  ];
>  
> -  checkPhase = ''
> -    nosetests --exclude=iotest
> -  '';
> +  disabledTestPaths = [
> +    # No such file or directory: 'which'

Can probably be solved by adding `which` to `nativeCheckInputs`?
