From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 02 Jul 2024 16:50:36 +0000
Message-ID: <320783.rc1662867323@nixpkgs.nixlore.dev>
In-Reply-To: <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1662867323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +      )
> +      (writeTextDir "setup.py"
> +        ''
> +          from platform import system
> +          from setuptools import Extension, setup
> +
> +
> +          setup(

Most of this should be moved to `pyproject.toml`, see https://setuptools.pypa.io/en/latest/userguide/ext_modules.html#building-extension-modules

Example: https://github.com/tree-sitter/tree-sitter-python/blob/71778c2a472ed00a64abf4219544edbf8e4b86d7/pyproject.toml
