From: "juliendiot42" <juliendiot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: all rPackages which `requireX` on Darwin platforms (MacOS)
Date: Wed, 12 Jun 2024 01:44:30 +0000
Message-ID: <319189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319189
X-GitHub-Login: juliendiot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Building a R-package listed in [`packagesRequiringX`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/default.nix#L747C3-L747C21) **on a Darwin platform**

For example (the first one in the list):
```sh
nix build .\#pkgs.rPackages.accrual
```
### Build log
```
error: Package ‘xvfb-run-1+g87f6705’ in /nix/store/kb5fn6qvfnj2b1ankgmp530apmvcnra1-source/pkgs/tools/misc/xvfb-run/default.nix:59 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
```
### Cause

Packages listed in `packagesRequiringX` have the build parameter `requireX` set to `true`. In such case, [`xvfb-run` is added to the `buildInputs`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/generic-builder.nix#L7):
```nix
  buildInputs = buildInputs ++ [R gettext] ++
                lib.optionals requireX [util-linux xvfb-run] ++ # <-- here
                lib.optionals stdenv.isDarwin [Cocoa Foundation gfortran libiconv];
```
However [`xvfb-run` is only available for linux](https://github.com/NixOS/nixpkgs/blob/5f6ccfaad57dd58f34581441fdea481bc508265a/pkgs/tools/misc/xvfb-run/default.nix#L60) (`platforms = platforms.linux;`) so the build will fail on Darwin platforms.

### Potential solution

There is [XQuartz](https://github.com/XQuartz) which *"provides support for X11 on macOS"* ([available in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/servers/x11/xquartz/default.nix#L98)), and seems to provide `xvfb`.

### Additional context

- This have been also discussed in PR https://github.com/NixOS/nixpkgs/pull/316086
- Developing and testing require access to a MacOS, which isn't always available to everyone.
- There is https://github.com/sickcodes/Docker-OSX that *"Run Mac OS X in Docker"* but I have never tested this tool.
- Until this is not fixed, if the `packagesRequiringX` should be carefully written to not contain packages which actually do not require X to not "break" some package unnecessarily.
- `packagesRequiringX` list a bit less than 200 packages but other packages may depend on some of them too.

### Notify maintainers

@jbedo

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319189
