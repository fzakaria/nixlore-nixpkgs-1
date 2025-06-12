From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams/stdenv: please consider adopting orphaned stdenv dependencies
Date: Thu, 12 Jun 2025 17:15:36 +0000
Message-ID: <416200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416200
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #412184 merged, these packages will always show if `showDerivationWarnings = [ "maintainerless" ]` is added, as they are dependencies of stdenv. These are actually basic packages for stdenv, so it may be more appropriate to let stdenv team take over, or developers can also see if they are willing to adopt them individually.

```
nix-repl> nixpkgs = import ./. { config.showDerivationWarnings = [ "maintainerless" ]; }

nix-repl> nixpkgs.stdenv
```

Gives the following output (filtered):

```
acl-2.3.2 pkgs/development/libraries/acl/default.nix
attr-2.5.2 pkgs/development/libraries/attr/default.nix
autoconf-2.72 pkgs/development/tools/misc/autoconf/default.nix
autoconf-archive-2024.10.16 pkgs/by-name/au/autoconf-archive/package.nix
automake-1.16.5 pkgs/development/tools/misc/automake/automake-1.16.x.nix
bash-5.2p37 pkgs/shells/bash/5.nix
bison-3.8.2 pkgs/by-name/bi/bison/package.nix
bootstrap-stage0-binutils-wrapper- pkgs/build-support/bintools-wrapper/default.nix
bootstrap-stage1-gcc-wrapper- pkgs/build-support/cc-wrapper/default.nix
ed-1.21.1 pkgs/by-name/ed/ed/package.nix
expand-response-params pkgs/by-name/ex/expand-response-params/package.nix
expat-2.7.1 pkgs/by-name/ex/expat/package.nix
findutils-4.10.0 pkgs/tools/misc/findutils/default.nix
flex-2.6.4 pkgs/development/tools/parsing/flex/default.nix
glibc-locales-2.40-66 pkgs/development/libraries/glibc/locales.nix
gmp-6.3.0 pkgs/development/libraries/gmp/6.x.nix
gnum4-1.4.19 pkgs/by-name/gn/gnum4/package.nix
gnumake-4.4.1 pkgs/development/tools/build-managers/gnumake/default.nix
gzip-1.14 pkgs/tools/compression/gzip/default.nix
isl-0.20 pkgs/development/libraries/isl/generic.nix
libmpc-1.3.1 pkgs/by-name/li/libmpc/package.nix
libtool-2.5.4 pkgs/development/tools/misc/libtool/libtool2.nix
libunistring-1.3 pkgs/development/libraries/libunistring/default.nix
linux-headers-6.12.7 pkgs/os-specific/linux/kernel-headers/default.nix
mpfr-4.2.2 pkgs/by-name/mp/mpfr/package.nix
patch-2.7.6 pkgs/tools/text/gnupatch/default.nix
patchelf-0.15.0 pkgs/development/tools/misc/patchelf/default.nix
perl5.40.0-gettext-1.07 pkgs/top-level/perl-packages.nix
perl-5.40.0 pkgs/development/interpreters/perl/interpreter.nix
pkg-config-0.29.2 pkgs/by-name/pk/pkg-config-unwrapped/package.nix
pkg-config-wrapper-0.29.2 pkgs/build-support/pkg-config-wrapper/default.nix
which-2.23 pkgs/by-name/wh/which/package.nix
zlib-1.3.1 pkgs/development/libraries/zlib/default.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416200
