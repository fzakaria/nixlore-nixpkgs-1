From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Wed, 23 Jul 2025 16:51:49 +0000
Message-ID: <425335.c3109407658@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3109407658
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The blast radius is pretty huge, nearly all my host configs stopped working on unstable. I have so far identified over 20 packages impacted besides the ones already called out in this thread. If there is anything that can be done to get textual fixed, I would be happy to help.
>
> EDIT: This is the overlay I use if someone needs it using the 07-08 hash from [@gepbird](https://github.com/gepbird)
>
> ...
>
> overlays/textual.nix
>
> ```nix
> {pinnedTextual}:
> final: prev: rec {
>   python3Packages =
>     prev.python3Packages
>     // {
>       textual =
>         pinnedTextual.legacyPackages.${prev.system}.python3Packages.textual;
>     };
> }
> ```
Fixing this through `pythonPackagesExtensions` is probably technically more correct.
It also means you don't need another version of nixpkgs to build your system.

~~I'm not going to bother with this myself, but I wanted to leave a note about this for anyone else in case people run into issues.~~

The below snippet is mostly stolen from <https://github.com/dtomvan/nixpkgs/tree/textual-unbreak%2Bgrammars>,
but is instead an overlay so I can keep updating other things until this is fixed.

This doesn't fix the broken grammars.
To do that:
- use that branch instead (won't get updates)
- use `applyPatches` (probably only possible if you `import` `nixpkgs`, but can use your normal `nixpkgs` input)
- use a clone of that branch and rebase on unstable whenever you want to update (more work, but gets updates)
```nix
pythonPackagesExtensions = (prev.pythonPackagesExtensions or [ ]) ++ [
  (_python-final: python-prev: {
    # NOTE: could patch nixpkgs for broken grammars using
    # `applyPatches` + <https://github.com/dtomvan/nixpkgs/commit/f0a1b58b7c882690540b893cd27422dfbf7c2ce4.patch>
    tree-sitter =
      let
        version = "0.24.0";
      in
      python-prev.tree-sitter.overridePythonAttrs {
        inherit version;
        src = final.fetchPypi {
          inherit version;
          pname = "tree-sitter";
          hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
        };
        # NOTE: not in the branch but was required on my system
        doCheck = false;
      };
    tree-sitter-rust =
      let
        version = "0.23.2";
      in
      python-prev.tree-sitter-rust.overridePythonAttrs {
        inherit version;
        src = final.fetchFromGitHub {
          owner = "tree-sitter";
          repo = "tree-sitter-rust";
          tag = "v${version}";
          hash = "sha256-aT+tlrEKMgWqTEq/NHh8Vj92h6i1aU6uPikDyaP2vfc=";
        };
      };
    textual = python-prev.textual.overridePythonAttrs {
      meta.broken = false;
    };
  })
];
```
