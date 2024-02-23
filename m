From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pg_featureserv: install assets and configuration file
Date: Fri, 23 Feb 2024 15:42:55 +0000
Message-ID: <290909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290909
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Install missing assets files and configuration file.

Manually tested:
```
$ DATABASE_URL="host=localhost" ./result/bin/pg_featureserv

INFO[0000] ----  pg_featureserv - Version 1.3.1 ----------
INFO[0000] Using config file: /nix/store/1xdvidb87cnqw1q66casrxmf5xplni54-pg_featureserv-1.3.1/share/config/pg_featureserv.toml
INFO[0000] Using database connection info from environment variable DATABASE_URL
INFO[0000] Connected as imincik to  @ localhost
INFO[0000] Serving HTTP  at http://0.0.0.0:9000
INFO[0000] CORS Allowed Origins: *
INFO[0000] ====  Service: pg-featureserv  ====
```
```
$ curl http://localhost:9000/

{"title":"pg-featureserv","description":"Crunchy Data Feature Server for PostGIS","links":[{"href":"http://localhost:9000/index","rel":"self","type":"application/json","title":"This document as JSON"},{"href":"http://localhost:9000/index.html","rel":"alternate","type":"text/html","title":"This document as HTML"},{"href":"http://localhost:9000/api","rel":"service-desc","type":"application/vnd.oai.openapi+json;version=3.0","title":"API definition"},{"href":"http://localhost:9000/conformance","rel":"conformance","type":"application/json","title":"OGC API conformance classes implemented by this server"},{"href":"http://localhost:9000/collections","rel":"data","type":"application/json","title":"collections"},{"href":"http://localhost:9000/functions","rel":"functions","type":"application/json","title":"functions"}]}% 
```
Without this PR, application would crash with missing asset files error.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/290909
base-commit: 0966640f5a48954381213d0de3f1db4db0c6431d
