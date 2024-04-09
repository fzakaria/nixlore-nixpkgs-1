From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] sourcehut.*: update all packages
Date: Tue, 09 Apr 2024 21:14:33 +0000
Message-ID: <302939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302939
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

New round of updates for all sourcehut packages, mostly just some very small minor bumps. Staying this close to upstream in a ~(bi-)monthly just makes life easier.
Testsuite look good.

Also fixes the following build failure for me, on unstable (~31-03-2024):

<pre>
error: builder for '/nix/store/vrq2hrm1b9viyq22s35g43iv48yb2wqq-buildsrht-worker-0.89.13.drv' failed with exit code 1;
       last 10 log lines:
       >   inflating: github.com/99designs/gqlgen@v0.17.39/plugin/resolvergen/testdata/singlefile/out/model.go
       >   inflating: github.com/99designs/gqlgen@v0.17.39/plugin/resolvergen/testdata/singlefile/out/resolver.go
       >   inflating: github.com/99designs/gqlgen@v0.17.39/plugin/servergen/server.go
       >   inflating: github.com/99designs/gqlgen@v0.17.39/plugin/servergen/server.gotpl
       >   inflating: github.com/99designs/gqlgen@v0.17.39/plugin/stubgen/stubs.go
       >   inflating: github.com/99designs/gqlgen@v0.17.39/plugin/stubgen/stubs.gotpl
       >   inflating: github.com/99designs/gqlgen@v0.17.39/testdata/gomod-with-leading-comments.mod
       >   inflating: github.com/99designs/gqlgen@v0.17.39/testdata/gqlgen.go
       > stat /build/source/worker/loaders: directory not found
       > /nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/vrq2hrm1b9viyq22s35g43iv48yb2wqq-buildsrht-worker-0.89.13.drv'.
error: builder for '/nix/store/kk0rvs8n41pqlla65cgqgnkil5aqsqs0-gitsrht-dispatch-0.85.7.drv' failed with exit code 1;
       last 10 log lines:
       >   inflating: github.com/99designs/gqlgen@v0.17.42/plugin/resolvergen/testdata/singlefile/out/model.go
       >   inflating: github.com/99designs/gqlgen@v0.17.42/plugin/resolvergen/testdata/singlefile/out/resolver.go
       >   inflating: github.com/99designs/gqlgen@v0.17.42/plugin/servergen/server.go
       >   inflating: github.com/99designs/gqlgen@v0.17.42/plugin/servergen/server.gotpl
       >   inflating: github.com/99designs/gqlgen@v0.17.42/plugin/stubgen/stubs.go
       >   inflating: github.com/99designs/gqlgen@v0.17.42/plugin/stubgen/stubs.gotpl
       >   inflating: github.com/99designs/gqlgen@v0.17.42/testdata/gomod-with-leading-comments.mod
       >   inflating: github.com/99designs/gqlgen@v0.17.42/testdata/gqlgen.go
       > stat /build/source/gitsrht-dispatch/loaders: directory not found
       > /nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/kk0rvs8n41pqlla65cgqgnkil5aqsqs0-gitsrht-dispatch-0.85.7.drv'.
error: builder for '/nix/store/i8c5gy87p8k9chk595xqz5flzrrcm127-hubsrht-api-0.17.5.drv' failed with exit code 1;
       last 10 log lines:
       >   inflating: github.com/99designs/gqlgen@v0.17.41/plugin/resolvergen/testdata/singlefile/out/model.go
       >   inflating: github.com/99designs/gqlgen@v0.17.41/plugin/resolvergen/testdata/singlefile/out/resolver.go
       >   inflating: github.com/99designs/gqlgen@v0.17.41/plugin/servergen/server.go
       >   inflating: github.com/99designs/gqlgen@v0.17.41/plugin/servergen/server.gotpl
       >   inflating: github.com/99designs/gqlgen@v0.17.41/plugin/stubgen/stubs.go
       >   inflating: github.com/99designs/gqlgen@v0.17.41/plugin/stubgen/stubs.gotpl
       >   inflating: github.com/99designs/gqlgen@v0.17.41/testdata/gomod-with-leading-comments.mod
       >   inflating: github.com/99designs/gqlgen@v0.17.41/testdata/gqlgen.go
       > stat /build/source/api/loaders: directory not found
       > /nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/i8c5gy87p8k9chk595xqz5flzrrcm127-hubsrht-api-0.17.5.drv'.
error: builder for '/nix/store/xb4jik4ms04zyjyygzjh129hln62l9bw-mansrht-api-0.16.3.drv' failed with exit code 1;
       last 10 log lines:
       >   inflating: github.com/99designs/gqlgen@v0.17.36/plugin/resolvergen/testdata/singlefile/out/model.go
       >   inflating: github.com/99designs/gqlgen@v0.17.36/plugin/resolvergen/testdata/singlefile/out/resolver.go
       >   inflating: github.com/99designs/gqlgen@v0.17.36/plugin/servergen/server.go
       >   inflating: github.com/99designs/gqlgen@v0.17.36/plugin/servergen/server.gotpl
       >   inflating: github.com/99designs/gqlgen@v0.17.36/plugin/stubgen/stubs.go
       >   inflating: github.com/99designs/gqlgen@v0.17.36/plugin/stubgen/stubs.gotpl
       >   inflating: github.com/99designs/gqlgen@v0.17.36/testdata/gomod-with-leading-comments.mod
       >   inflating: github.com/99designs/gqlgen@v0.17.36/testdata/gqlgen.go
       > stat /build/source/api/loaders: directory not found
       > /nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/xb4jik4ms04zyjyygzjh129hln62l9bw-mansrht-api-0.16.3.drv'.
</pre>

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/302939
base-commit: 84680a15731bd790384d068745e2ac9cc7eadbc9
