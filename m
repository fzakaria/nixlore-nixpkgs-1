From: "apt-install-coffee" <apt-install-coffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=E2=80=8EcargoSetupPostUnpackHook_writes_config.toml_in_incorre?= =?utf-8?q?ct_directory?=
Date: Thu, 14 Nov 2024 01:11:02 +0000
Message-ID: <355788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355788
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
[cargoSetupPostUnpackHook:35](https://github.com/NixOS/nixpkgs/blob/a56d8a9a8a6747338d56f8b5b1aaded544f83722/pkgs/build-support/rust/hooks/cargo-setup-hook.sh#L35)
```
   config="$cargoDepsCopy/.cargo/config.toml"
    if [[ ! -e $config ]]; then
      config=@defaultConfig@
    fi;

    tmp_config=$(mktemp)
    substitute $config $tmp_config \
      --subst-var-by vendor "$cargoDepsCopy"
    cat ${tmp_config} >> .cargo/config.toml

    cat >> .cargo/config.toml <<'EOF'
    @cargoConfig@
EOF
```
outputs the generated .cargo/config into the parent directory (.cargo/config.toml) instead of the source directory ($sourceRoot/.cargo/config.toml), and is ignored later in the build process.

## Steps To Reproduce

Steps to reproduce the behavior:

1. cross compile a rust package to a host not already supported in the target's .cargo/config.toml file, and keep the failed result e.g.
`nix build .#nixosConfigurations.<SYSTEM>.pkgs.pkgsCross.aarch64-multiplatform-musl.uutils-coreutils --keep-failed`
```
error: builder for '/nix/store/clmrq4a5x82qp8ny4wv7p4p6fwqsl86l-uutils-coreutils-aarch64-unknown-linux-musl-0.0.27.drv' failed with exit code 2;
       last 25 log lines:
       >    Compiling linux-raw-sys v0.4.12
       >    Compiling clap_lex v0.5.0
       >    Compiling cfg_aliases v0.1.1
       >    Compiling strsim v0.10.0
       >    Compiling regex-syntax v0.8.2
       >    Compiling nix v0.28.0
       >    Compiling anstyle-parse v0.2.0
       >    Compiling either v1.8.0
       >    Compiling thiserror v1.0.61
       >    Compiling arrayvec v0.7.4
       > error: linker `cc` not found
       >   |
       >   = note: No such file or directory (os error 2)
       >
       > error: could not compile `syn` (build script) due to 1 previous error
```
2. lookup the output directory contents, then check the project's config.toml:
```
# ls -a nix-build-uutils-coreutils-aarch64-unknown-linux-musl-0.0.27.drv-0/
.  ..  .cargo  env-vars  source  tmp.U4OhRIF97m  uutils-coreutils-0.0.27-vendor.tar.gz

# cat nix-build-uutils-coreutils-aarch64-unknown-linux-musl-0.0.27.drv-0/source/.cargo/config.toml
[target.x86_64-unknown-redox]
linker = "x86_64-unknown-redox-gcc"

[target.'cfg(clippy)']
rustflags = [
    "-Wclippy::use_self",
    "-Wclippy::needless_pass_by_value",
    "-Wclippy::semicolon_if_nothing_returned",
    "-Wclippy::single_char_pattern",
    "-Wclippy::explicit_iter_loop",
    "-Wclippy::if_not_else",
]

```
## Expected behavior
The packaged .cargo/config.toml should be modified include the targets made by cargoSetupPostUnpackHook.
## Additional context
As it stands, this causes cargo to look for the incorrect linker, and to ignore the set crt-static value.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jordan/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jordan/.nix-profile/etc/xdg/nix/nix.conf:/home/jordan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/jordan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jordan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/k1iys4jifr01ql4bzafl6ny71qzw32wz-lix-2.91.1/share`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`
```
## Notify maintainers
@mmlb @winterqt @figsoda
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355788
