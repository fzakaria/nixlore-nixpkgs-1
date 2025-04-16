From: "franalbani" <franalbani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix build: `set -xe` leaks outside buildPhase
Date: Wed, 16 Apr 2025 01:30:31 +0000
Message-ID: <399303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399303
X-GitHub-Login: franalbani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Describe the bug

Using `set -ex` inside the `buildPhase` of a flake, will show a **lot** of internal nix stuff.

# Steps To Reproduce

I've created this `flake.nix` example:

```nix
{
  description = "A flake demonstrating Nix set -xe bug";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      packages.x86_64-linux.default = pkgs.stdenv.mkDerivation {
        name = "set-xe-bug-test";
        version = "0.1.0";

        src = ./.;

        buildPhase = ''
          # This should affect only this script, but appears to leak into Nix internals
          set -xe

          echo "Simple test command"
          mkdir -p test-dir
          touch test-dir/test-file

          # Save a message to include in the output
          echo "Build completed" > build-output.txt
        '';

        installPhase = ''
          mkdir -p $out/share
          cp build-output.txt $out/share/
        '';
      };
    };
}
```

You can run it with `nix build -L` and see a really long output of which I'm only quoting this:

```
set-xe-bug-test> ++ [[ -z '' ]]
set-xe-bug-test> ++ return
set-xe-bug-test> + exitHandler
set-xe-bug-test> + exitCode=0
set-xe-bug-test> + set +e
set-xe-bug-test> + '[' -n '' ']'
set-xe-bug-test> + ((  0 != 0  ))
set-xe-bug-test> + runHook exitHook
set-xe-bug-test> + local hookName=exitHook
set-xe-bug-test> + shift
set-xe-bug-test> + local 'hooksSlice=exitHooks[@]'
set-xe-bug-test> + local hook
set-xe-bug-test> + for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
set-xe-bug-test> + _logHook exitHook '_callImplicitHook 0 exitHook'
set-xe-bug-test> + [[ -z 2 ]]
set-xe-bug-test> + local hookKind=exitHook
set-xe-bug-test> + local 'hookExpr=_callImplicitHook 0 exitHook'
set-xe-bug-test> + shift 2
```

# Expected behavior

Only to see things related to my script:

```console
$ nix build -L
warning: creating lock file '"/tmp/qwe/flake.lock"':
• Added input 'nixpkgs':
    'github:NixOS/nixpkgs/2631b0b7abcea6e640ce31cd78ea58910d31e650?narHash=sha256-LWqduOgLHCFxiTNYi3Uj5Lgz0SR%2BXhw3kr/3Xd0GPTM%3D' (2025-04-12)
set-xe-bug-test> Running phase: unpackPhase
set-xe-bug-test> unpacking source archive /nix/store/ms3dhg8xjga4yffdk6af3h5qzzkxi97r-jvzp5kl13h9ddflxj8iwqw14ra64lszp-source
set-xe-bug-test> source root is jvzp5kl13h9ddflxj8iwqw14ra64lszp-source
set-xe-bug-test> Running phase: patchPhase
set-xe-bug-test> Running phase: updateAutotoolsGnuConfigScriptsPhase
set-xe-bug-test> Running phase: configurePhase
set-xe-bug-test> no configure script, doing nothing
set-xe-bug-test> Running phase: buildPhase
set-xe-bug-test> +++ echo 'Simple test command'
set-xe-bug-test> Simple test command
set-xe-bug-test> +++ mkdir -p test-dir
set-xe-bug-test> +++ touch test-dir/test-file
set-xe-bug-test> +++ echo 'Build completed'
set-xe-bug-test> Running phase: installPhase
set-xe-bug-test> Running phase: fixupPhase
set-xe-bug-test> shrinking RPATHs of ELF executables and libraries in /nix/store/01z55jqqsznf3sj37b5ljs05qjbfxxqj-set-xe-bug-test
set-xe-bug-test> checking for references to /build/ in /nix/store/01z55jqqsznf3sj37b5ljs05qjbfxxqj-set-xe-bug-test...
set-xe-bug-test> patching script interpreter paths in /nix/store/01z55jqqsznf3sj37b5ljs05qjbfxxqj-set-xe-bug-test
```


## Metadata

```console
$ nix-env --version
nix-env (Nix) 2.27.1
```

## Additional context

I'm new to Nix, so I did the example with claude.ai help.

## Checklist

- [ ] checked [latest Nix manual] \([source])
- [x] checked [open bug issues and pull requests] for possible duplicates

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399303
