From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: eza
Date: Mon, 12 Feb 2024 15:21:25 +0000
Message-ID: <288311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288311
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build eza

### Build log
```
 Compiling url v2.2.1
   Compiling eza v0.18.2 (/build/source)
thread 'main' panicked at cargo-auditable/src/collect_audit_data.rs:77:9:
cargo metadata failure: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=split-debuginfo --print=crate-name --print=cfg` (exit status: 1)
  --- stderr
  error: unknown start of token: `
   --> <anon>:1:19
    |
  1 | warning: function `foo` is never used
    |                   ^
    |
  help: Unicode character '`' (Grave Accent) looks like ''' (Single Quote), but it is not
    |
  1 | warning: function 'foo` is never used
    |                   ~

  error: unknown start of token: `
   --> <anon>:1:23
    |
  1 | warning: function `foo` is never used
    |                       ^
    |
  help: Unicode character '`' (Grave Accent) looks like ''' (Single Quote), but it is not
    |
  1 | warning: function `foo' is never used
    |                       ~

  error: unknown start of token: `
   --> <anon>:7:11
    |
  7 |   = note: `#[warn(dead_code)]` on by default
    |           ^
    |
  help: Unicode character '`' (Grave Accent) looks like ''' (Single Quote), but it is not
    |
  7 |   = note: '#[warn(dead_code)]` on by default
    |           ~

  error: unknown start of token: `
   --> <anon>:7:30
    |
  7 |   = note: `#[warn(dead_code)]` on by default
    |                              ^
    |
  help: Unicode character '`' (Grave Accent) looks like ''' (Single Quote), but it is not
    |
  7 |   = note: `#[warn(dead_code)]' on by default
    |                              ~

  error: unexpected closing delimiter: `)`
    --> <anon>:11:6
     |
  4  | 1 | const unsafe fn foo(p: *const u8) -> isize { p.offset_from(p) }
     |                                                -                  - ...matches this closing brace
     |                                                |
     |                                                this opening brace...
  ...
  11 | ccess)]
     |      ^ unexpected closing delimiter

  error: aborting due to 5 previous errors


note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `eza` (build script)
warning: build failed, waiting for other jobs to finish...
error: build of '/nix/store/rmbcmars3mg712rmsz03vjrxjpnbfc8p-eza-0.18.2.drv' on 'ssh://nix-builder@192.168.0.22' failed: builder for '/nix/store/rmbcmars3mg712rmsz03vjrxjpnbfc8p-eza-0.18.2.drv' failed with exit code 101;
       last 10 log lines:
       >   ...
       >   11 | ccess)]
       >      |      ^ unexpected closing delimiter
       >
       >   error: aborting due to 5 previous errors
       >
       >
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > error: could not compile `eza` (build script)
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/rmbcmars3mg712rmsz03vjrxjpnbfc8p-eza-0.18.2.drv'.
error: builder for '/nix/store/rmbcmars3mg712rmsz03vjrxjpnbfc8p-eza-0.18.2.drv' failed with exit code 1

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 23.11 (Tapir), 23.11.4144.c1a3b4e3ddda`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"alien, android-nixpkgs, nixgl, nixos-23.11-small, nixpkgs1809-18.09-small, nixpkgs2003-20.03-small, nixpkgs2009-20.09-small, nixpkgs2105-21.05-small, nixpkgs2111-21.11-small, nixpkgs2205-22.05-small, nixpkgs2211-22.11-small, nixpkgs2305-23.05-small, nixpkgs2311-23.11-small, nixpkgsmaster, nixpkgsunstable, nur"`
 - channels(sss): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288311
