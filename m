From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.lsp-tree-sitter: 0.0.15 -> 0.0.16
Date: Sun, 11 Aug 2024 00:58:01 +0000
Message-ID: <333617.rc1712842617@nixpkgs.nixlore.dev>
In-Reply-To: <333617.patch.908013a89b09@nixpkgs.nixlore.dev>
References: <333617@nixpkgs.nixlore.dev> <333617.patch.908013a89b09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333617#discussion_r1712842617
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lsp-tree-sitter/default.nix b/pkgs/development/python-modules/lsp-tree-sitter/default.nix
> @@ -14,21 +15,24 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-nRzyVZFgb08M0I+xmhuX1LDwPsghlBLdZ2Ou8stKzk0=";
>    };
>  
>    build-system = [
>      setuptools-generate
>      setuptools-scm
> +    pythonRelaxDepsHook

We no longer need to add pythonRelaxDepsHook manually.

> For ease of use, both buildPythonPackage and buildPythonApplication will automatically add pythonRelaxDepsHook if either pythonRelaxDeps or pythonRemoveDeps is specified.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
