From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: google-chrome
Date: Thu, 05 Sep 2024 07:45:42 +0000
Message-ID: <339729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339729
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build (add) google-chrome from nixpkgs/master (the exact commit with problem from this issue #338703)

### Build log

```
error: builder for '/nix/store/9vvzl5mzdws2brrk33scr88vmc45yb7b-google-chrome-128.0.6613.113.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       >
       > Builder called die: makeWrapper doesn't understand the arg --simulate-outdated-no-au=Tue, 31 Dec 2099 23:59:59 GMT
       > Backtrace:
       > 185 makeShellWrapper /nix/store/y2hsygxffx6rswk0l7ycppigqcpdl0lp-make-shell-wrapper-hook/nix-support/setup-hook
       > 37 makeWrapper /nix/store/y2hsygxffx6rswk0l7ycppigqcpdl0lp-make-shell-wrapper-hook/nix-support/setup-hook
       > 1743 runPhase /nix/store/ffr5qkpiyl0bdz15w1b8hmqnclw6938h-stdenv-linux/setup
       > 1749 genericBuild /nix/store/ffr5qkpiyl0bdz15w1b8hmqnclw6938h-stdenv-linux/setup
       > 4 main /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
       >
       For full logs, run 'nix log /nix/store/9vvzl5mzdws2brrk33scr88vmc45yb7b-google-chrome-128.0.6613.113.drv'.
```
```
❯ nix log /nix/store/9vvzl5mzdws2brrk33scr88vmc45yb7b-google-chrome-128.0.6613.113.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/9vvzl5mzdws2brrk33scr88vmc45yb7b-google-chrome-128.0.6613.113.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }

Builder called die: makeWrapper doesn't understand the arg --simulate-outdated-no-au=Tue, 31 Dec 2099 23:59:59 GMT
Backtrace:
185 makeShellWrapper /nix/store/y2hsygxffx6rswk0l7ycppigqcpdl0lp-make-shell-wrapper-hook/nix-support/setup-hook
37 makeWrapper /nix/store/y2hsygxffx6rswk0l7ycppigqcpdl0lp-make-shell-wrapper-hook/nix-support/setup-hook
1743 runPhase /nix/store/ffr5qkpiyl0bdz15w1b8hmqnclw6938h-stdenv-linux/setup
1749 genericBuild /nix/store/ffr5qkpiyl0bdz15w1b8hmqnclw6938h-stdenv-linux/setup
4 main /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@jnsgruk @johnrtitor @fzakaria

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.11 (Vicuna), 24.11.20240905.4a6b938`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5s3fwih59zg3sirmx6xz37zdha9m0r60-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339729
