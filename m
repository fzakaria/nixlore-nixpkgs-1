From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] triforce-lv2: refactor package; add myself as maintainer
Date: Wed, 25 Jun 2025 17:25:31 +0000
Message-ID: <419729.c3005591963@nixpkgs.nixlore.dev>
In-Reply-To: <419729@nixpkgs.nixlore.dev>
References: <419729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419729#issuecomment-3005591963
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> overriding installPhase of buildRustDerivation is not a bad thing

Before changes, the package is built twice and there are no cargo tests. But yes, there are still some regressions (specifically in cargo flags within the Makefile not matching `cargoBuildHook`) and there's also a test recipe with `hyperfine` which should be included if possible.

```
Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target aarch64-unknown-linux-gnu --offline --profile release
   Compiling proc-macro2 v1.0.95
   Compiling autocfg v1.4.0
   Compiling unicode-ident v1.0.18
   Compiling syn v1.0.109
   Compiling lv2-sys v2.0.0
   Compiling paste v1.0.15
   Compiling bytemuck v1.23.0
   Compiling typenum v1.18.0
   Compiling version_check v0.9.5
   Compiling safe_arch v0.7.4
   Compiling wide v0.7.32
   Compiling rawpointer v0.2.1
   Compiling strength_reduce v0.2.4
   Compiling wmidi v3.1.0
   Compiling rustfft v6.3.0
   Compiling num-traits v0.2.19
   Compiling matrixmultiply v0.3.10
   Compiling quote v1.0.40
   Compiling syn v2.0.101
   Compiling num-integer v0.1.46
   Compiling num-complex v0.4.6
   Compiling approx v0.5.1
   Compiling primal-check v0.3.4
   Compiling transpose v0.2.3
   Compiling num-rational v0.4.2
   Compiling simba v0.9.0
   Compiling urid-derive v0.1.1
   Compiling lv2-core-derive v2.1.1
   Compiling nalgebra-macros v0.2.2
   Compiling urid v0.1.0
   Compiling lv2-units v0.1.3
   Compiling lv2-core v3.0.0
   Compiling lv2-atom v2.0.0
   Compiling lv2-urid v2.1.0
   Compiling lv2-midi v1.2.0
   Compiling lv2 v0.6.0
   Compiling nalgebra v0.33.2
   Compiling triforce-lv2 v0.3.2 (/build/source)
    Finished `release` profile [optimized] target(s) in 14.10s
Finished cargoBuildHook
Running phase: checkPhase
Executing cargoCheckHook
cargoCheckHook flags: -j 8 --profile release --target aarch64-unknown-linux-gnu --offline --
   Compiling triforce-lv2 v0.3.2 (/build/source)
    Finished `release` profile [optimized] target(s) in 6.22s
     Running unittests src/lib.rs (target/aarch64-unknown-linux-gnu/release/deps/triforce-ddfd3bdbf85397ba)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests triforce

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
cargo build --release
   Compiling num-traits v0.2.19
   Compiling lv2-sys v2.0.0
   Compiling bytemuck v1.23.0
   Compiling typenum v1.18.0
   Compiling matrixmultiply v0.3.10
   Compiling urid v0.1.0
   Compiling strength_reduce v0.2.4
   Compiling rawpointer v0.2.1
   Compiling wmidi v3.1.0
   Compiling safe_arch v0.7.4
   Compiling lv2-core v3.0.0
   Compiling lv2-units v0.1.3
   Compiling wide v0.7.32
   Compiling rustfft v6.3.0
   Compiling lv2-atom v2.0.0
   Compiling lv2-urid v2.1.0
   Compiling lv2-midi v1.2.0
   Compiling num-integer v0.1.46
   Compiling num-complex v0.4.6
   Compiling approx v0.5.1
   Compiling lv2 v0.6.0
   Compiling transpose v0.2.3
   Compiling primal-check v0.3.4
   Compiling num-rational v0.4.2
   Compiling simba v0.9.0
   Compiling nalgebra v0.33.2
   Compiling triforce-lv2 v0.3.2 (/build/source)
    Finished `release` profile [optimized] target(s) in 13.32s
```

There's also double forward slashes, not fatal, but not very good either. The goal of this PR is to refactor the package code. 

```shellsession
install -dDm0755 //nix/store/...
```

Also ` useFetchCargoVendor` has been deprecated as of NixOS 25.05 and later

> r-ryantm can update it just fine with its default update script

That's fine, I'll drop this change since I wasn't aware of this. 

> `with lib;` in the meta section is not a bad thing

The change was based on https://github.com/NixOS/nixpkgs/issues/371862 tracking `with lib;` usage. Since this is a wholesale refactoring of the builder code I thought to include it. It's not a show-stopper (and closer to a nitpick in this specific instance though there are still footguns https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242). I'll remove it if you don't find it necessary since it'll just get caught in a treewide reformat if a project-wide consensus is reached. 

My thoughts are that the nixpkgs package code itself is self-documenting so avoiding things like `with lib;` helps signal that there are reasons to avoid it.
