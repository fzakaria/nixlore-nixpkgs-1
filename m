From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycdio: drop nose dependency
Date: Sun, 28 Jul 2024 22:01:28 +0000
Message-ID: <330695.rc1694344533@nixpkgs.nixlore.dev>
In-Reply-To: <330695.patch.2736355cf94a@nixpkgs.nixlore.dev>
References: <330695@nixpkgs.nixlore.dev> <330695.patch.2736355cf94a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330695#discussion_r1694344533
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
> @@ -29,23 +32,33 @@ buildPythonPackage rec {
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
>  
>    # Run tests using nosetests but first need to install the binaries
>    # to the root source directory where they can be found.
> -  checkPhase = ''
> +  preCheck = ''
>      ./setup.py install_lib -d .

Running `setup.py` directly is deprecated so we should figure out a way to avoid this.
