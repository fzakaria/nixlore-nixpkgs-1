From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Wed, 31 Jul 2024 21:12:42 +0000
Message-ID: <331173.rc1699113061@nixpkgs.nixlore.dev>
In-Reply-To: <331173.rc1699077798@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev> <331173.rc1699077798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#discussion_r1699113061
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pathspec,
> +  tree-sitter-languages,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "grep-ast";
> +  version = "0.3.3";
> +

It doesn't, though. I get this error.
```
greg@jude ~/s/nixpkgs init-grep-ast @ nix build ".#python3Packages.grep-ast"
warning: Git tree '/home/greg/src/nixpkgs' is dirty
error: builder for '/nix/store/0ybl3jji0zvn2pkxmyz6mis7c4bdw6xv-python3.12-grep-ast-0.3.3.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1310, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'setuptools'
       >
       > ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
       For full logs, run 'nix log /nix/store/0ybl3jji0zvn2pkxmyz6mis7c4bdw6xv-python3.12-grep-ast-0.3.3.drv'.
```
