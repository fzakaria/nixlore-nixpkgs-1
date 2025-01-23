From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Thu, 23 Jan 2025 19:00:30 +0000
Message-ID: <370750.c2610787066@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2610787066
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox` dependency `pkgsCross.wasm32-unknown-none.stdenv.cc` is also broken on `staging` on `x86_64-linux` as:

```
# Sorry, don't know a better way to refer it directly:
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build --no-link -f. pkgsCross.wasm32-unknown-none.stdenv.cc
...
wasm32-unknown-none-clang-wrapper> substituteStream() in derivation wasm32-unknown-none-clang-wrapper-19.1.6: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/n827sk63y2ivpzbmvaknqzvhg1dwr2gh-wasm32-unknown-none-clang-wrapper-19.1.6/nix-support/cc-cflags')
wasm32-unknown-none-clang-wrapper> ERROR: noBrokenSymlinks: the symlink /nix/store/n827sk63y2ivpzbmvaknqzvhg1dwr2gh-wasm32-unknown-none-clang-wrapper-19.1.6/resource-root/share points to a missing target /nix/store/y00382p3x89ycrdri0fqrpwdw8h08mwx-compiler-rt-wasm32-unknown-none-19.1.6/share
wasm32-unknown-none-clang-wrapper> ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```
