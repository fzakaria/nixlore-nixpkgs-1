From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Wed, 04 Sep 2024 22:21:25 +0000
Message-ID: <327446.rc1744577875@nixpkgs.nixlore.dev>
In-Reply-To: <327446.rc1740156355@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.rc1740156355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1744577875
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qwt/default.nix b/pkgs/development/python-modules/qwt/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dependencies = [
> +    qtpy
> +  ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    # Not propagating this, to allow one to choose to either choose a pyqt /
> +    # pyside implementation
> +    pyqt6

> I agree and that's also not in upstream's dependencies.

OTH the module is not functional without a qt python module available - this strengthens my position that simply imitating blindly upstream's `install_requires` is not always accurate - do you want to ensure a Python library is functional without any additional dependency? Or do you want to simply copy-paste lines from their `setup.py` or `pyproject.toml`?
