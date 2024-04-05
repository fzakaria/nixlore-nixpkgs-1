From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should we reduce Agda closure size by 4.4 GiB by unbundling libHSAgda.a and GHC?
Date: Fri, 05 Apr 2024 14:49:29 +0000
Message-ID: <285261.c2039995368@nixpkgs.nixlore.dev>
In-Reply-To: <285261@nixpkgs.nixlore.dev>
References: <285261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285261#issuecomment-2039995368
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently have a number of parallel installations of Agda on my machines, and I'd like to see a reduction of closure size. I think there are two separate space hogs:

1. The `Agda` Haskell library.  The [manual](https://nixos.org/manual/nixpkgs/stable/#haskell-packaging-helpers) mentions two helpers to reduce closure size: `justStaticExecutables` (removes references to libraries and docs) and `enableSeparateBinOutput` (installs binaries in a separate `bin` output). I tried setting `enableSeparateBinOutput`, but it breaks `agda-mode`.See below
2. The `ghc` attribute passed to `agda.withPackages`: I don't use Agda's GHC backend, so I provide a "fake GHC" to reduce closure size:
    ```nix
    # Use with callPackage:
    {
      agda,
      writeShellApplication,
    }: let
      fake-ghc = writeShellApplication {
        name = "ghc";
        text = ''
          echo "Compiling Agda via GHC has been disabled" 1>&2
          exit 2
        '';
      };
    in
    agda.withPackages {
      pkgs = p: [
        p.standard-library
        p.cubical
      ];
      ghc = fake-ghc;
    }
    ```
    Maybe `agda.withPackages` could be changed so that `agda.withPackages { ghc = null; }` disables compilation via GCH. E.g. we could pass `--with-compiler=<GHC stub>` and `--ghc-dont-call-ghc` to the wrapped `agda` binary.

---

I applied `enableSeparateBinOutput` to the `Agda` Haskell package [here](https://github.com/phijor/nixpkgs/tree/agda-separate-bin-output). Running `nixpkgs-review` results in the following output:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- cedille
- emacsPackages.cedille

  1 package failed to build:

- emacsPackages.agda2-mode

  Build log of `emacsPackages.agda2-mode`
```log
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
/nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 1578: /nix/store/4lni1yr0lcdylwlrv52cl1gn92sgnpsj-Agda-2.6.4.3/bin/agda-mode: No such file or directory
```
