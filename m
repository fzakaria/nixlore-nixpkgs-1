From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] ntfy-sh: 2.8.0 -> 2.9.0
Date: Sun, 10 Mar 2024 22:02:39 +0000
Message-ID: <294836.r1926710886@nixpkgs.nixlore.dev>
In-Reply-To: <294836@nixpkgs.nixlore.dev>
References: <294836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294836#pullrequestreview-1926710886
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to build:

```
$ nix-build -A ntfy-sh
this derivation will be built:
  /nix/store/l6i7wkjihg9wd1xjcnjcz0il9lhq5v58-ntfy-sh-2.9.0.drv
building '/nix/store/l6i7wkjihg9wd1xjcnjcz0il9lhq5v58-ntfy-sh-2.9.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/79gw8bg1100jkjdz0z5d867gvqcapp8c-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
make: git: No such file or directory
make: git: No such file or directory
python3 -m venv ./venv
(. venv/bin/activate && python3 -m mkdocs build)
Error: MkDocs encountered an error parsing the configuration file: while constructing a Python object
cannot find module 'material.extensions.emoji' (No module named 'material.extensions')
  in "/build/source/mkdocs.yml", line 67, column 20
make: *** [Makefile:123: docs-build] Error 1
/nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/l6i7wkjihg9wd1xjcnjcz0il9lhq5v58-ntfy-sh-2.9.0.drv' failed with exit code 2;
```
