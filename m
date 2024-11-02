From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyscard: 2.1.1 -> 2.2.0
Date: Sat, 02 Nov 2024 22:44:24 +0000
Message-ID: <353230.rc1826866290@nixpkgs.nixlore.dev>
In-Reply-To: <353230.rc1826866162@nixpkgs.nixlore.dev>
References: <353230@nixpkgs.nixlore.dev> <353230.rc1826866162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353230#discussion_r1826866290
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
> @@ -37,36 +37,31 @@ buildPythonPackage rec {
> [...]
> -        substituteInPlace smartcard/scard/winscarddll.c \
> -          --replace-fail "libpcsclite.so.1" \
> -                    "${lib.getLib pcsclite}/lib/libpcsclite${stdenv.hostPlatform.extensions.sharedLibrary}"
> -      '';
> +    ''
> +      substituteInPlace pyproject.toml \
> +        --replace-fail 'requires = ["setuptools","swig"]' 'requires = ["setuptools"]'
> +    ''

That package is mostly unnecessary, since pyscard only runs the swig binary to generate the bindings and does not actually depend on the python package.
