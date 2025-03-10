From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 20:38:29 +0000
Message-ID: <388749.c2711769776@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711769776
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > [4156c9d](https://github.com/NixOS/nixpkgs/commit/4156c9df4c89ae1e37df128c072276f97c92293f) breaks user's ability to modify the `EUNOMIA_HOME` and otherwise is no different from the current behaviour
> > > > 
> > > > 
> > > > `--prefix` allows override by outer environment, I think that might be the reason it behaves differently in your local environment before.
> > > 
> > > 
> > > `EUNOMIA_HOME` is expected to be a path and not `:`-separated array of paths
> > 
> > 
> > Yeah I know (I wrote this part of home-finding code).
> > I believe this is how it works, from [nixpkgs practice](https://github.com/NixOS/nixpkgs/blob/b7f73db2b5de1b189f968d63c8fe9efc1d49a598/pkgs/by-name/st/sticky/package.nix#L60) and [impl](https://github.com/NixOS/nixpkgs/blob/b7f73db2b5de1b189f968d63c8fe9efc1d49a598/pkgs/build-support/setup-hooks/make-wrapper.sh#L30)
> 
> I checked [a4aa6be](https://github.com/NixOS/nixpkgs/commit/a4aa6bec9ed2d2d1c27cd54d167461775a34ebf1) and it does not work this way. `ecc-rs`:
> 
> ```shell
> #! /nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash -e
> export LIBCLANG_PATH='/nix/store/j6hkmkijipl535dpimvjyh8bv5qjin4h-clang-19.1.7-lib/lib'
> EUNOMIA_HOME=${EUNOMIA_HOME:+':'$EUNOMIA_HOME':'}
> EUNOMIA_HOME=${EUNOMIA_HOME/':''$HOME/.local/share/eunomia'':'/':'}
> EUNOMIA_HOME='$HOME/.local/share/eunomia'$EUNOMIA_HOME
> EUNOMIA_HOME=${EUNOMIA_HOME#':'}
> EUNOMIA_HOME=${EUNOMIA_HOME%':'}
> export EUNOMIA_HOME
> export PATH='/nix/store/ls0g67nsklb2vn3vc9dnksa1adfgq32a-clang-wrapper-19.1.7/bin:/nix/store/ppczfasmhhi2h0xfca89qm2rw6pdng9b-llvm-binutils-19.1.7/bin:/nix/store/fcny04vmfnkqc4ym5m9znckswlq9pglg-gnused-4.9/bin:/nix/store/4k90qpzh1a4sldhnf7cxwkm9c0agq4fp-bash-interactive-5.2p37/bin'
> exec -a "$0" "/nix/store/3sg0r2fr9yx3h8w7xpv52nrqnz4x3l4c-ecc-1.0.27/bin/.ecc-rs-wrapped" "$@"
> ```
> 
> I replaced the last line with `/usr/bin/env`
> 
> `env -i ./ecc-rs` gave me
> 
> ```
> PWD=/tmp/foo
> LIBCLANG_PATH=/nix/store/j6hkmkijipl535dpimvjyh8bv5qjin4h-clang-19.1.7-lib/lib
> SHLVL=1
> EUNOMIA_HOME=$HOME/.local/share/eunomia
> PATH=/nix/store/ls0g67nsklb2vn3vc9dnksa1adfgq32a-clang-wrapper-19.1.7/bin:/nix/store/ppczfasmhhi2h0xfca89qm2rw6pdng9b-llvm-binutils-19.1.7/bin:/nix/store/fcny04vmfnkqc4ym5m9znckswlq9pglg-gnused-4.9/bin:/nix/store/4k90qpzh1a4sldhnf7cxwkm9c0agq4fp-bash-interactive-5.2p37/bin
> _=/usr/bin/env
> ```
> 
> and `env -i EUNOMIA_HOME=$HOME/.local/share/eunomia ./ecc-rs` produces
> 
> ```
> PWD=/tmp/foo
> LIBCLANG_PATH=/nix/store/j6hkmkijipl535dpimvjyh8bv5qjin4h-clang-19.1.7-lib/lib
> SHLVL=1
> EUNOMIA_HOME=$HOME/.local/share/eunomia:/home/nikita/.local/share/eunomia
> PATH=/nix/store/ls0g67nsklb2vn3vc9dnksa1adfgq32a-clang-wrapper-19.1.7/bin:/nix/store/ppczfasmhhi2h0xfca89qm2rw6pdng9b-llvm-binutils-19.1.7/bin:/nix/store/fcny04vmfnkqc4ym5m9znckswlq9pglg-gnused-4.9/bin:/nix/store/4k90qpzh1a4sldhnf7cxwkm9c0agq4fp-bash-interactive-5.2p37/bin
> _=/usr/bin/env
> ```

Oh.. I have an idea, how about just use `--set` and making it an arg so that user could easily override it?
