From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clingo: init
Date: Sun, 21 Jul 2024 17:21:51 +0000
Message-ID: <327955.rc1685781277@nixpkgs.nixlore.dev>
In-Reply-To: <327955.rc1685769008@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev> <327955.rc1685769008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955#discussion_r1685781277
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clingo/default.nix b/pkgs/development/python-modules/clingo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  python,
> +  cffi,
> +  clingo,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  inherit (clingo) pname version src;

Nope, what I currently have is correct. All the python source files match what's in the wheel.

```
[gavin@gavin-laptop-nixos-1:~/repos/nixpkgs]$ diff -r result/lib/python3.12/site-packages/ /home/gavin/Downloads/clingo-5.7.1-pp310-pypy310_pp73-manylinux_2_17_x86_64.manylinux2014_x86_64
Only in result/lib/python3.12/site-packages/clingo: _clingo.abi3.so
Only in /home/gavin/Downloads/clingo-5.7.1-pp310-pypy310_pp73-manylinux_2_17_x86_64.manylinux2014_x86_64/clingo: clingo.h
Only in /home/gavin/Downloads/clingo-5.7.1-pp310-pypy310_pp73-manylinux_2_17_x86_64.manylinux2014_x86_64/clingo: clingo.hh
Only in /home/gavin/Downloads/clingo-5.7.1-pp310-pypy310_pp73-manylinux_2_17_x86_64.manylinux2014_x86_64/clingo: _clingo.pypy310-pp73-x86_64-linux-gnu.so
Only in result/lib/python3.12/site-packages/clingo: __pycache__
Only in /home/gavin/Downloads/clingo-5.7.1-pp310-pypy310_pp73-manylinux_2_17_x86_64.manylinux2014_x86_64: clingo-5.7.1.dist-info
Only in result/lib/python3.12/site-packages/: clingo_cffi_system-5.5.0.post6.dist-info
Only in /home/gavin/Downloads/clingo-5.7.1-pp310-pypy310_pp73-manylinux_2_17_x86_64.manylinux2014_x86_64: clingo.libs
```
