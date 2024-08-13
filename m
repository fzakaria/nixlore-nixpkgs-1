From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lspce-module: 1.1.0-unstable-2024-07-14 -> 1.1.0-unstable-2024-08-04
Date: Tue, 13 Aug 2024 21:12:18 +0000
Message-ID: <332629.c2287146679@nixpkgs.nixlore.dev>
In-Reply-To: <332629@nixpkgs.nixlore.dev>
References: <332629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332629#issuecomment-2287146679
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `emacs.pkgs.rime` is not exactly built inside melpaBuild. It is overriden in the file `melpa-packages.nix`

Why is `overrideAttrs` relevant here?  The point is that only one build helper (`melpaBuild`) is used so there is no composability issue.

> How should rime be built if it was not accepted by MELPA?

Create a normal manual elisp package and move what is now in `overrideAttrs` to `melpaBuild`.  That's it.  Nothing special.

Example
```nix
{
  melpaBuild,
  fetchFromGitHub,
  librime,
  dash,
  popup,
  posframe,
}:

melpaBuild {
  pname = "rime";
  version = "1.0.5-unstable-2024-01-30";

  src = fetchFromGitHub {
    owner = "DogLooksGood";
    repo = "emacs-rime";
    rev = "d8c0a99b0282d3e0aca53146789f6864181228e7";
    hash = "sha256-rx9SvIuMVL0Vt1uKbLhxbxTKyftdRp/BVj71hJIyQi4=";
  };

  packageRequires = [
    dash
    popup
    posframe
  ];

  buildInputs = [ librime ];

  preBuild = ''
    make lib
    export RIME_LIB_DIR=$NIX_BUILD_TOP/rime-lib
    mkdir -p $RIME_LIB_DIR
    cp *.so $RIME_LIB_DIR
  '';

  postInstall = ''
    install -m444 -t $out/share/emacs/site-lisp/elpa/rime-* $RIME_LIB_DIR/*.so
  '';

  ignoreCompilationError = false;
}
```
> The best I can think in this situation is to inject lspce-module as an extra attribute inside melpaBuild.

What is the point of this completely syntactic refactoring?  I fail to see how it improves user experience for overriding.  In this implementation, to override `lspce`, `files` still has to be changed besides `src`, `version` and `lspce-module`.

---

About composability, I find that with some modifications, the rust build helper does compose well with elisp build helpers.  See the rewriting of `lspce` in https://github.com/NixOS/nixpkgs/pull/334476.
