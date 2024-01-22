From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Allow streaming layered containers with non-root Nix store
Date: Mon, 22 Jan 2024 12:27:44 +0000
Message-ID: <282886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282886
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This opens the way towards building images where Nix can be used as an unprivileged user (in single-user mode).

The following creates a container where you can run e.g. `nix-shell -p hello --run hello` as a non-root user:
```nix
{ system ? builtins.currentSystem
, nixpkgs ? <nixpkgs>}:
let
  pkgs = import nixpkgs { inherit system; };
  pkgsLinux = import nixpkgs { system = "x86_64-linux"; };
in
pkgs.dockerTools.streamLayeredImage rec {
  name = "non-root-nix";
  tag = "latest";
  uid = 1000;
  gid = 1000;
  uname = "user";
  gname = "user";
  contents = with pkgsLinux; [
    coreutils
    nix
  ];
  enableFakechroot = true;
  fakeRootCommands = ''
    set -eu
    ${pkgsLinux.dockerTools.shadowSetup}
    ${pkgsLinux.shadow}/bin/groupadd --gid ${toString gid} ${gname}
    ${pkgsLinux.shadow}/bin/useradd --create-home --uid ${toString uid} --gid ${toString gid} ${uname}
    mkdir /nix/var /nix/var/nix
    chown ${toString uid}:${toString gid} /nix /nix/var /nix/var/nix
    mkdir -m1777 /tmp
  '';
  config = {
    User = "user";
    Cmd = ["${pkgsLinux.bashInteractive}/bin/bash"];
    Env = [
      "NIX_PATH=nixpkgs=${nixpkgs}"
      "GIT_SSL_CAINFO=${pkgsLinux.cacert}/etc/ssl/certs/ca-bundle.crt"
      "SSL_CERT_FILE=${pkgsLinux.cacert}/etc/ssl/certs/ca-bundle.crt"
    ];
  };
}
```
## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282886
base-commit: c3b6d62a117ba25c95bfe1e261867595a990061a
