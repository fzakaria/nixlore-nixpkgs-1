From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Wed, 17 Sep 2025 02:46:22 +0000
Message-ID: <401281.c3301025904@nixpkgs.nixlore.dev>
In-Reply-To: <401281@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#issuecomment-3301025904
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something interesting between the setup hook commit and the rustc commit:
```
[nix-shell:~/src/nixpkgs]$ strings result-2/bin/rg | rg "alloc\/"
/private/tmp/nix-build-rustc-1.89.0.drv-1/rustc-1.89.0-src/library/alloc/src/string.rs
/private/tmp/nix-build-rustc-1.89.0.drv-1/rustc-1.89.0-src/library/alloc/src/slice.rs
/private/tmp/nix-build-rustc-1.89.0.drv-1/rustc-1.89.0-src/library/alloc/src/collections/btree/node.rs
/private/tmp/nix-build-rustc-1.89.0.drv-1/rustc-1.89.0-src/library/alloc/src/collections/btree/map/entry.rs
```
```
[nix-shell:~/src/nixpkgs]$ strings result/bin/.cargo-wrapped | rg "alloc\/"
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/collections/btree/map/entry.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/collections/btree/node.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/string.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/raw_vec/mod.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/borrow.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/string.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/slice.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/vec/spec_from_iter_nested.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/vec/mod.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/vec/in_place_collect.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/slice.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/slice.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/sync.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/slice.rs
/rustc/29483883eed69d5fb4db01964cdf2af4d86e9cb2/library/alloc/src/string.rs
```
Where's that `/rustc/.../...` path coming from?!
