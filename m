From: "sivertism" <sivertism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustc-wasm32
Date: Sat, 09 Dec 2023 13:55:10 +0000
Message-ID: <273142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273142
X-GitHub-Login: sivertism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build rustc-wasm32 `nix shell nixpkgs#rustc-wasm32`

### Build log
```console
[sivert@surface:~]$ sudo nix-channel --update
unpacking channels...

[sivert@surface:~]$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-23.05
nixos-hardware https://github.com/NixOS/nixos-hardware/archive/master.tar.gz

[sivert@surface:~]$ nix shell nixpkgs#rustc-wasm32
error: builder for '/nix/store/iymif5rxh0m0lbqdrzakvfsji08dh622-rustc-1.73.0.drv' failed with exit code 2;
       last 10 log lines:
       >    Compiling cmake v0.1.48
       >    Compiling object v0.32.0
       >    Compiling hex v0.4.3
       >    Compiling termcolor v1.2.0
       >    Compiling build_helper v0.1.0 (/build/rustc-1.73.0-src/src/tools/build_helper)
       >     Finished dev [unoptimized] target(s) in 57.70s
       > thread 'main' panicked at 'Target "wasm32-unknown-wasi" does not have a "wasi-root" key', compile.rs:295:17
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > Build completed unsuccessfully in 0:00:58
       > make: *** [Makefile:12: all] Error 1
       For full logs, run 'nix log /nix/store/iymif5rxh0m0lbqdrzakvfsji08dh622-rustc-1.73.0.drv'.
```
### Additional context

Excerpt from the full log, showing build config
```
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/j8r9pf9f9g9yzgmr0nzx3whcs9mjkgdf-rustc-1.73.0 --release-channel=stable --set=build.rustc=/nix/store/ylg9pr9zydkxwlsjfwqxnv7qg5xd6ny>
configure: processing command line
configure: 
configure: build.configure-args := ['--prefix=/nix/store/j8r9pf9f9g9yzgmr0nzx3whc ...
configure: install.prefix       := /nix/store/j8r9pf9f9g9yzgmr0nzx3whcs9mjkgdf-ru ...
configure: rust.channel         := stable
configure: build.rustc          := /nix/store/ylg9pr9zydkxwlsjfwqxnv7qg5xd6nyn-ru ...
configure: build.cargo          := /nix/store/pr8kzi0hhpq5sh646yhj4ar761hrn5k6-ca ...
configure: target.x86_64-unknown-linux-gnu.cc := /nix/store/90h6k8ylkgn81k10190v5 ...
configure: target.x86_64-unknown-linux-gnu.cc := /nix/store/90h6k8ylkgn81k10190v5 ...
configure: target.wasm32-unknown-wasi.cc := /nix/store/90h6k8ylkgn81k10190v5c9ldy ...
configure: target.x86_64-unknown-linux-gnu.linker := /nix/store/90h6k8ylkgn81k101 ...
configure: target.x86_64-unknown-linux-gnu.linker := /nix/store/90h6k8ylkgn81k101 ...
configure: target.wasm32-unknown-wasi.linker := /nix/store/90h6k8ylkgn81k10190v5c ...
configure: target.x86_64-unknown-linux-gnu.cxx := /nix/store/90h6k8ylkgn81k10190v ...
configure: target.x86_64-unknown-linux-gnu.cxx := /nix/store/90h6k8ylkgn81k10190v ...
configure: target.wasm32-unknown-wasi.cxx := /nix/store/90h6k8ylkgn81k10190v5c9ld ...
configure: target.x86_64-unknown-linux-gnu.crt-static := False
configure: target.x86_64-unknown-linux-gnu.crt-static := False
configure: target.wasm32-unknown-wasi.crt-static := True
configure: target.x86_64-unknown-linux-gnu.llvm-config := /nix/store/waq6fnibkdvq ...
configure: target.x86_64-unknown-linux-gnu.llvm-config := /nix/store/waq6fnibkdvq ...
configure: target.wasm32-unknown-wasi.llvm-config := /nix/store/waq6fnibkdvq7rmgl ...
configure: build.docs           := False
configure: build.tools          := ['rustc', 'rust-analyzer-proc-macro-srv']
configure: rust.rpath           := True
configure: build.vendor         := True
configure: build.build          := x86_64-unknown-linux-gnu
configure: build.host           := ['x86_64-unknown-linux-gnu']
configure: build.target         := ['wasm32-unknown-wasi', 'x86_64-unknown-linux- ...
configure: llvm.link-shared     := True
configure: build.profiler       := True
configure: profile              := dist
configure: 
configure: writing `config.toml` in current directory
configure: 
configure: run `python /build/rustc-1.73.0-src/x.py --help`
```
### Notify maintainers
@Havvy
teams.rust.members (how do I tag a team?)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273142
