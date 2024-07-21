From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clingo: init
Date: Sun, 21 Jul 2024 16:05:10 +0000
Message-ID: <327955.rc1685769937@nixpkgs.nixlore.dev>
In-Reply-To: <327955.patch.bf3cfff65a6f@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev> <327955.patch.bf3cfff65a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955#discussion_r1685769937
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clingo/default.nix b/pkgs/development/python-modules/clingo/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  dependencies = [ cffi ];
> +  nativeBuildInputs = [ python ];
> +  buildInputs = [ clingo ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/${python.sitePackages}/clingo/lib/"
> +    cp -Tr "${clingo}/lib" "$out/${python.sitePackages}/clingo/lib/"

Creating a symlink would be cheaper, though I wonder why we need to copy these at all. The wheel distributed under the `clingo` name looks like this:

```
clingo/
clingo/__init__.py
clingo/__main__.py
clingo/_clingo.cpython-312-x86_64-linux-gnu.so
clingo/_internal.py
clingo/application.py
clingo/ast.py
clingo/backend.py
clingo/clingo.h
clingo/clingo.hh
clingo/configuration.py
clingo/control.py
clingo/core.py
clingo/propagator.py
clingo/py.typed
clingo/script.py
clingo/solving.py
clingo/statistics.py
clingo/symbol.py
clingo/symbolic_atoms.py
clingo/theory.py
clingo/theory_atoms.py
clingo/util.py
clingo-5.7.1.dist-info/
clingo-5.7.1.dist-info/LICENSE.md
clingo-5.7.1.dist-info/METADATA
clingo-5.7.1.dist-info/RECORD
clingo-5.7.1.dist-info/WHEEL
clingo-5.7.1.dist-info/top_level.txt
clingo.libs/
```
