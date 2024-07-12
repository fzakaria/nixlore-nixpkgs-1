From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Sapling
Date: Fri, 12 Jul 2024 04:43:56 +0000
Message-ID: <326455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326455
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nix build github:nixos/nixpkgs#sapling`

### Build log
```
warning: variable does not need to be mutablelone, check...
   --> lib/hgcommands/src/commands/debug/wait.rs:109:29
    |
109 |                         let mut repo = Repo::load(&repo_path, &[], &[])?;
    |                             ----^^^^
    |                             |
    |                             help: remove this `mut`
    |
    = note: `#[warn(unused_mut)]` on by default

warning: `pyrepo` (lib) generated 10 warnings (run `cargo fix --lib -p pyrepo` to apply 9 suggestions)
warning: `hgcommands` (lib) generated 1 warning (run `cargo fix --lib -p hgcommands` to apply 1 suggestion)
error: linking with `/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/cc` failed: exit status: 1
  |
  = note: LC_ALL="C" PATH="/nix/store/1hq56j30d1136l0km99i058a456xgy10-rustc-1.78.0/lib/rustlib/x86_64-unknown-linux-gnu/bin:/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/bin:/ni>
  = note: /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: /build/source/eden/scm/build/cargo-target/release/deps/libcpython-889eb9634c8cdbfd.rlib(cpython-889eb9634c8cdbfd.cp>
          cpython.f63c1c8146fbd344-cgu.05:(.text._ZN7cpython7objects6string8PyString4data17h4a24aecb047d5160E+0x17): undefined reference to `_PyUnicode_Ready'
          /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: /build/source/eden/scm/build/cargo-target/release/deps/libcpython-889eb9634c8cdbfd.rlib(cpython-889eb9634c8cdbfd.cp>
          cpython.f63c1c8146fbd344-cgu.05:(.text._ZN7cpython7objects6string8PyString15to_string_lossy17hcb9c5b407ddde9dfE+0x1a): undefined reference to `_PyUnicode_Ready'
          collect2: error: ld returned 1 exit status
          
  = note: some `extern` functions couldn't be found; some native libraries may need to be installed or have their path specified
  = note: use the `-l` flag to specify native libraries to link
  = note: use the `cargo:rustc-link-lib` directive to specify the native libraries to link with Cargo (see https://doc.rust-lang.org/cargo/reference/build-scripts.html#rustc-link-lib)

error: could not compile `hgmain` (bin "hgmain") due to 1 previous error
error: compilation of Rust target 'hgmain' failed
/nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
```
### Additional context

### Notify maintainers

@pbar1 @thoughtpolice

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240710.c94583e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.0pre20240709_142e566`
 - channels(keanu): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/7afznrdxn17v37yakapfwak2s48yyrjq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326455
