From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pg_tileserv: install assets and configuration file
Date: Sun, 25 Feb 2024 07:06:41 +0000
Message-ID: <291302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291302
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Install missing assets files and configuration file.

Manually tested:
```
$ DATABASE_URL="host=localhost database=postgres" ./result/bin/pg_tileserv

INFO[0000] pg_tileserv 1.0.11
INFO[0000] Run with --help parameter for commandline options
INFO[0000] Using database connection info from environment variable DATABASE_URL
INFO[0000] Using config file: /nix/store/gwwn9fsl52ab6q5bxajvgww5xbjhmrq9-pg_tileserv-1.0.11/share/config/pg_tileserv.toml
INFO[0000] Serving HTTP  at http://0.0.0.0:7800/
INFO[0000] Serving HTTPS at http://0.0.0.0:7801/
INFO[0000] Using CoordinateSystem.SRID 3857 with bounds [-2.00375083427892e+07, -2.00375083427892e+07, 2.00375083427892e+07, 2.00375083427892e+07]
INFO[0000] Connected as 'imincik' to 'postgres' @ 'localhost'
INFO[0000] Serving HTTP  at 0.0.0.0:7800
```
```
$ curl localhost:7800

<html>
  <head>
    <title>pg_tileserv</title>

  </head>
  <style type="text/css">
    body {margin:0;padding:0;font-family:sans-serif;}
    h1 {padding:1em;margin:0;width:auto;background:#0167B4;color:white;}
    #content {padding:1em 2em;line-height:1.3em;}
    h2 {font-size:120%;}
  </style>
<body>
  <h1>pg_tileserv</h1>
<div id="content">

  <h2>Service Metadata</h2>
  <ul>
    <li><strong><a href='index.json'>index.json</a></strong> for layer list</li>
  </ul>

  <h2>Table Layers</h2>
  <ul>

  </ul>

  <h2>Function Layers</h2>
  <ul>

  </ul>
</div>
</body>
</html>
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/291302
base-commit: 0966640f5a48954381213d0de3f1db4db0c6431d
