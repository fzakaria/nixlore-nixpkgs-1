From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.neo: drop nose dependency
Date: Wed, 31 Jul 2024 18:27:36 +0000
Message-ID: <330882.rc1698936560@nixpkgs.nixlore.dev>
In-Reply-To: <330882.patch.3dea5add9d5c@nixpkgs.nixlore.dev>
References: <330882@nixpkgs.nixlore.dev> <330882.patch.3dea5add9d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330882#discussion_r1698936560
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neo/default.nix b/pkgs/development/python-modules/neo/default.nix
> @@ -30,11 +32,16 @@ buildPythonPackage rec {
> [...]
> +    which
> +  ];
>  
> -  checkPhase = ''
> -    nosetests --exclude=iotest
> -  '';
> +  disabledTestPaths = [
> +    # No such file or directory: '/homeless-shelter/hdf5_plugin_path_maxwell'

Can you try adding a `preCheck` hook with `export HOME=$(mktemp -d)`? Usually that fixes these errors.
