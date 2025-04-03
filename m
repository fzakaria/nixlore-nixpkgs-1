From: "rocky-rose" <rocky-rose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Emacs_on_macOS_=E2=80=94_build_failure_prevents_the_application?= =?utf-8?q?_from_opening?=
Date: Thu, 03 Apr 2025 08:15:06 +0000
Message-ID: <395703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395703
X-GitHub-Login: rocky-rose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After a macOS whole–system update, I was unable to open Emacs. It gave me an error about an issue with opening the application. I tried to rebuild my home manager configuration using two different commands, one of which is traditional, and another which is flake based. I also tried to reinstall it using the Determinate Systems nix installer that I used in the first place.

My apologies if this is not the right repository forum. I’m trying to wrangle many third party tools together.

[Determiniate Systems nix installer](https://github.com/DeterminateSystems/nix-installer)

This is the macOS–style dialog I got when I opened the app:
https://github.com/user-attachments/assets/b88d36cf-49ae-454f-8a80-725aaca78e8d

I ran these home–manager commands in my home manager directory.

This is the relevant snippet from my flake–based home manager configuration:
```nix
programs.emacs = {
    enable = true;
    package = (pkgs.emacsWithPackagesFromUsePackage {
      # Use my existing configuration as the default.
      config = ./dotfiles/emacs/init.el;
      defaultInitFile = true;

      # Install Emacs packages.
      extraEmacsPackages = epkgs: [
        epkgs.exec-path-from-shell
        epkgs.use-package
      	epkgs.nix-mode
        epkgs.todotxt-mode
      ];
    });
};
```
The flake–based approach and its output:
```
➜  home-manager nix flake update && nix run home-manager/release-24.11 -- switch --flake .
error: builder for '/nix/store/3dm07x2yvh8g8lihjapa6fnbrkmzqkmd-emacs-exec-path-from-shell-20240411.859.drv' failed with exit code 134;
       last 13 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/85gaxqkgn4mj1npzajrqs6lj67isgk8s-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > /private/tmp/nix-build-emacs-exec-path-from-shell-20240411.859.drv-0 /private/tmp/nix-build-emacs-exec-path-from-shell-20240411.859.drv-0/source
       > dyld[2667]: Library not loaded: /nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib
       >   Referenced from: <20F8344C-4328-343F-8725-C8BC8C95F5F0> /nix/store/96dnylbmrv5ayqc049ahmpm53qb3xn8i-emacs-30.1/bin/emacs-30.1
       >   Reason: tried: '/nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib' (no such file), '/nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/usr/local/lib/libgccjit.0.dylib' (no such file), '/usr/lib/libgccjit.0.dylib' (no such file, not in dyld cache)
       > /nix/store/nxybyv1j7awpcb29v7dy25f88r716y23-stdenv-darwin/setup: line 1735:  2667 Abort trap: 6           emacs --batch -Q -L "$NIX_BUILD_TOP/package-build" -l "$melpa2nix" -f melpa2nix-build-package $ename $melpaVersion $commit
       For full logs, run:
         nix log /nix/store/3dm07x2yvh8g8lihjapa6fnbrkmzqkmd-emacs-exec-path-from-shell-20240411.859.drv
error: 1 dependencies of derivation
[...]
```
The traditional approach:
```
➜  home-manager nix run home-manager/release-24.11 -- switch
error: builder for '/nix/store/3dm07x2yvh8g8lihjapa6fnbrkmzqkmd-emacs-exec-path-from-shell-20240411.859.drv' failed with exit code 134;
       last 13 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/85gaxqkgn4mj1npzajrqs6lj67isgk8s-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > /private/tmp/nix-build-emacs-exec-path-from-shell-20240411.859.drv-0 /private/tmp/nix-build-emacs-exec-path-from-shell-20240411.859.drv-0/source
       > dyld[2879]: Library not loaded: /nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib
       >   Referenced from: <20F8344C-4328-343F-8725-C8BC8C95F5F0> /nix/store/96dnylbmrv5ayqc049ahmpm53qb3xn8i-emacs-30.1/bin/emacs-30.1
       >   Reason: tried: '/nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib' (no such file), '/nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/usr/local/lib/libgccjit.0.dylib' (no such file), '/usr/lib/libgccjit.0.dylib' (no such file, not in dyld cache)
       > /nix/store/nxybyv1j7awpcb29v7dy25f88r716y23-stdenv-darwin/setup: line 1735:  2879 Abort trap: 6           emacs --batch -Q -L "$NIX_BUILD_TOP/package-build" -l "$melpa2nix" -f melpa2nix-build-package $ename $melpaVersion $commit
       For full logs, run:
         nix log /nix/store/3dm07x2yvh8g8lihjapa6fnbrkmzqkmd-emacs-exec-path-from-shell-20240411.859.drv
error: 1 dependencies of derivation '/nix/store/d8628l4m79w3lji14vk0d4wq0cl3grdm-emacs-with-packages-30.1.drv' failed to build
[...]
```
## Steps To Reproduce

1. Install Nix with the Determinate Systems installer on top of macOS.
2. Use a flake, standalone approach to install Home Manager.
3. Configure `programs.emacs`.
4. Build the home manager configuration as a flake.
5. Try to open the macOS app.

## Expected behavior

There shouldn’t be any error in building, nor in opening the application.

## Metadata
```
nix-env (Determinate Nix 3.2.1) 2.27.1
```
## Additional context

This didn’t happen before the macOS update.

## Checklist

- [ ] checked [latest Nix manual] \([source])
- [x] checked [open bug issues and pull requests] for possible duplicates

[latest Nix manual]: https://nixos.org/manual/nix/unstable/
[source]: https://github.com/NixOS/nix/tree/master/doc/manual/source
[open bug issues and pull requests]: https://github.com/NixOS/nix/labels/bug

---

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395703
