From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [23.11] python3Packages.aiohttp: apply patches for CVE-2024-30251
Date: Fri, 03 May 2024 09:56:21 +0000
Message-ID: <308764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308764
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://github.com/aio-libs/aiohttp/security/advisories/GHSA-5m98-qgg9-wh84

A slight adjustment has been made to cebe526b9c34dc3a3da9140409db63014bc4cf19 in order to resolve a conflict in `tests/test_client_functional.py`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Built with `nixpkgs-review pr --package-regex 'python.*aiohttp.*' 308764`:

Result of `nixpkgs-review pr 308764` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  60 packages built:

- python310Packages.aiohttp
- python310Packages.aiohttp-apispec
- python310Packages.aiohttp-apispec.dist
- python310Packages.aiohttp-basicauth
- python310Packages.aiohttp-basicauth.dist
- python310Packages.aiohttp-cors
- python310Packages.aiohttp-cors.dist
- python310Packages.aiohttp-jinja2
- python310Packages.aiohttp-jinja2.dist
- python310Packages.aiohttp-oauthlib
- python310Packages.aiohttp-oauthlib.dist
- python310Packages.aiohttp-openmetrics
- python310Packages.aiohttp-openmetrics.dist
- python310Packages.aiohttp-remotes
- python310Packages.aiohttp-remotes.dist
- python310Packages.aiohttp-retry
- python310Packages.aiohttp-retry.dist
- python310Packages.aiohttp-socks
- python310Packages.aiohttp-socks.dist
- python310Packages.aiohttp-swagger
- python310Packages.aiohttp-swagger.dist
- python310Packages.aiohttp-wsgi
- python310Packages.aiohttp-wsgi.dist
- python310Packages.aiohttp.dist
- python310Packages.opentelemetry-instrumentation-aiohttp-client
- python310Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python310Packages.pytest-aiohttp
- python310Packages.pytest-aiohttp.dist
- python310Packages.webtest-aiohttp
- python310Packages.webtest-aiohttp.dist
- python311Packages.aiohttp
- python311Packages.aiohttp-apispec
- python311Packages.aiohttp-apispec.dist
- python311Packages.aiohttp-basicauth
- python311Packages.aiohttp-basicauth.dist
- python311Packages.aiohttp-cors
- python311Packages.aiohttp-cors.dist
- python311Packages.aiohttp-jinja2
- python311Packages.aiohttp-jinja2.dist
- python311Packages.aiohttp-oauthlib
- python311Packages.aiohttp-oauthlib.dist
- python311Packages.aiohttp-openmetrics
- python311Packages.aiohttp-openmetrics.dist
- python311Packages.aiohttp-remotes
- python311Packages.aiohttp-remotes.dist
- python311Packages.aiohttp-retry
- python311Packages.aiohttp-retry.dist
- python311Packages.aiohttp-socks
- python311Packages.aiohttp-socks.dist
- python311Packages.aiohttp-swagger
- python311Packages.aiohttp-swagger.dist
- python311Packages.aiohttp-wsgi
- python311Packages.aiohttp-wsgi.dist
- python311Packages.aiohttp.dist
- python311Packages.opentelemetry-instrumentation-aiohttp-client
- python311Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python311Packages.pytest-aiohttp
- python311Packages.pytest-aiohttp.dist
- python311Packages.webtest-aiohttp
- python311Packages.webtest-aiohttp.dist

Result of `nixpkgs-review pr 308764` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.aiohttp-apispec
- python310Packages.aiohttp-apispec.dist
- python311Packages.aiohttp-apispec
- python311Packages.aiohttp-apispec.dist

  56 packages built:

- python310Packages.aiohttp
- python310Packages.aiohttp-basicauth
- python310Packages.aiohttp-basicauth.dist
- python310Packages.aiohttp-cors
- python310Packages.aiohttp-cors.dist
- python310Packages.aiohttp-jinja2
- python310Packages.aiohttp-jinja2.dist
- python310Packages.aiohttp-oauthlib
- python310Packages.aiohttp-oauthlib.dist
- python310Packages.aiohttp-openmetrics
- python310Packages.aiohttp-openmetrics.dist
- python310Packages.aiohttp-remotes
- python310Packages.aiohttp-remotes.dist
- python310Packages.aiohttp-retry
- python310Packages.aiohttp-retry.dist
- python310Packages.aiohttp-socks
- python310Packages.aiohttp-socks.dist
- python310Packages.aiohttp-swagger
- python310Packages.aiohttp-swagger.dist
- python310Packages.aiohttp-wsgi
- python310Packages.aiohttp-wsgi.dist
- python310Packages.aiohttp.dist
- python310Packages.opentelemetry-instrumentation-aiohttp-client
- python310Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python310Packages.pytest-aiohttp
- python310Packages.pytest-aiohttp.dist
- python310Packages.webtest-aiohttp
- python310Packages.webtest-aiohttp.dist
- python311Packages.aiohttp
- python311Packages.aiohttp-basicauth
- python311Packages.aiohttp-basicauth.dist
- python311Packages.aiohttp-cors
- python311Packages.aiohttp-cors.dist
- python311Packages.aiohttp-jinja2
- python311Packages.aiohttp-jinja2.dist
- python311Packages.aiohttp-oauthlib
- python311Packages.aiohttp-oauthlib.dist
- python311Packages.aiohttp-openmetrics
- python311Packages.aiohttp-openmetrics.dist
- python311Packages.aiohttp-remotes
- python311Packages.aiohttp-remotes.dist
- python311Packages.aiohttp-retry
- python311Packages.aiohttp-retry.dist
- python311Packages.aiohttp-socks
- python311Packages.aiohttp-socks.dist
- python311Packages.aiohttp-swagger
- python311Packages.aiohttp-swagger.dist
- python311Packages.aiohttp-wsgi
- python311Packages.aiohttp-wsgi.dist
- python311Packages.aiohttp.dist
- python311Packages.opentelemetry-instrumentation-aiohttp-client
- python311Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python311Packages.pytest-aiohttp
- python311Packages.pytest-aiohttp.dist
- python311Packages.webtest-aiohttp
- python311Packages.webtest-aiohttp.dist

The test failures I got on `aiohttp-apispec` do not seem to be related to this change.
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308764
base-commit: a304d03065b85235a75df2811f6b6699bbd4fb1a
