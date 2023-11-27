From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-lsp-ruff: 1.6.0 -> 2.0.0
Date: Mon, 27 Nov 2023 14:55:46 +0000
Message-ID: <270201.rc1406286106@nixpkgs.nixlore.dev>
In-Reply-To: <270201.rc1406263209@nixpkgs.nixlore.dev>
References: <270201@nixpkgs.nixlore.dev> <270201.rc1406263209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270201#discussion_r1406286106
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-ruff/default.nix b/pkgs/development/python-modules/python-lsp-ruff/default.nix
> @@ -3,37 +3,44 @@
> [...]
>    };
>  
>    postPatch = ''
>      # ruff binary is used directly, the ruff python package is not needed
>      sed -i '/"ruff>=/d' pyproject.toml
>      sed -i 's|sys.executable, "-m", "ruff"|"${ruff}/bin/ruff"|' pylsp_ruff/plugin.py
> +    sed -i -e '/sys.executable/,+2c"${ruff}/bin/ruff",' -e 's|assert "ruff" in call_args|assert "${ruff}/bin/ruff" in call_args|' tests/test_ruff_lint.py
> +    sed -i -e "s|workspace.root_path|'/tmp/'|g" tests/*.py

Done !
