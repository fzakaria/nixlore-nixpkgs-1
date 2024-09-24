From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Basic freebsd cross-compilation evaluation is broken on master
Date: Tue, 24 Sep 2024 05:14:05 +0000
Message-ID: <344131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344131
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ nix-build -A pkgsCross.x86_64-freebsd.hello
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'hello-x86_64-unknown-freebsd-2.12.1'
         whose name attribute is located at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'stdenv' of derivation 'hello-x86_64-unknown-freebsd-2.12.1'
         at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:365:15:
          364|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          365|       inherit stdenv;
             |               ^
          366|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
┏━ 1 Errors:
┃ error:
┃        … while calling the 'derivationStrict' builtin
┃          at <nix/derivation-internal.nix>:34:12:
┃            33|
┃            34|   strict = derivationStrict drvAttrs;
┃              |            ^
┃            35|
┃
┃        … while evaluating derivation 'hello-x86_64-unknown-freebsd-2.12.1'
┃          whose name attribute is located at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7
┃
┃        … while evaluating attribute 'stdenv' of derivation 'hello-x86_64-unknown-freebsd-2.12.1'
┃          at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:365:15:
┃           364|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
┃           365|       inherit stdenv;
┃              |               ^
┃           366|
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: infinite recursion encountered
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 07:12:13 after 1s
```
As reference the commit I checked is fc7bc3bca1e7
This is a blocker for heaving freebsd cross compilation tested in the nix package manager.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344131
