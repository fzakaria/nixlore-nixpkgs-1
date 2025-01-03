From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri: 2.1.1 -> 2.2.0
Date: Fri, 03 Jan 2025 20:07:24 +0000
Message-ID: <370500.c2569755154@nixpkgs.nixlore.dev>
In-Reply-To: <370500@nixpkgs.nixlore.dev>
References: <370500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370500#issuecomment-2569755154
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370500`

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- alcom
- cinny-desktop
- modrinth-app
- modrinth-app-unwrapped

  :x: 3 packages failed to build:

- gale
- surrealist
- wealthfolio

  :white_check_mark: 10 packages built:

- cargo-tauri
- cargo-tauri_1
- en-croissant
- gg-jj
- gitbutler
- insulator2
- mouse-actions-gui
- pot
- restic-browser
- slimevr

Seems these failures come from updater info not being patched out of `tauri.conf.json`. Not sure if it's only now being exposed because of this update, but it's something that should've been done on our end anyways -- similar to [gitbutler](https://github.com/NixOS/nixpkgs/blob/a32a06fee7f60a027d492302eba857b2faadb5fb/pkgs/by-name/gi/gitbutler/package.nix#L51). CC @TomaSajt @MDM23 @kilianar

Logs
```
error: builder for '/nix/store/qw2c05avwl49rcacmgvr5s0by9xyy17z-gale-1.1.4.drv' failed with exit code 1;
       last 25 log lines:
       >     |
       > 320 |     fn dependants<'a>(
       >     |                   -- lifetime `'a` declared here
       > ...
       > 324 |     ) -> impl Iterator<Item = &ProfileMod> + 'a {
       >     |                               ^ this elided lifetime gets resolved as `'a`
       >     |
       >     = note: `#[warn(elided_named_lifetimes)]` on by default
       >
       > warning: unused variable: `exe_path`
       >    --> src/prefs/mod.rs:235:30
       >     |
       > 235 | fn default_steam_library_dir(exe_path: Option<&Path>) -> Option<PathBuf> {
       >     |                              ^^^^^^^^ help: if this is intentional, prefix it with an underscore: `_exe_path`
       >     |
       >     = note: `#[warn(unused_variables)]` on by default
       >
       > warning: `gale` (lib) generated 3 warnings (run `cargo fix --lib -p gale` to apply 1 suggestion)
       >     Finished `release` profile [optimized] target(s) in 41m 25s
       >     Built application at: /build/source/target/aarch64-unknown-linux-gnu/release/gale
       >     Bundling Gale_1.1.4_arm64.deb (/build/source/target/aarch64-unknown-linux-gnu/release/bundle/deb/Gale_1.1.4_arm64.deb)
       >     Finished 1 bundle at:
       >         /build/source/target/aarch64-unknown-linux-gnu/release/bundle/deb/Gale_1.1.4_arm64.deb
       >
       >     Error A public key has been found, but no private key. Make sure to set `TAURI_SIGNING_PRIVATE_KEY` environment variable.
       For full logs, run 'nix log /nix/store/qw2c05avwl49rcacmgvr5s0by9xyy17z-gale-1.1.4.drv'.
error: builder for '/nix/store/rrjag84p9igabh9d4spsssj32n02r91b-surrealist-3.0.8.drv' failed with exit code 1;
       last 25 log lines:
       >    Compiling tiny_http v0.12.0
       >    Compiling rust-ini v0.21.0
       >    Compiling open v5.1.2
       >    Compiling tar v0.4.41
       >    Compiling byte-unit v5.1.4
       >    Compiling tempfile v3.10.1
       >    Compiling surrealist v0.0.0 (/build/source/src-tauri)
       >    Compiling fern v0.6.2
       >    Compiling os_info v3.8.2
       >    Compiling os_pipe v1.1.5
       >    Compiling shared_child v1.0.0
       >    Compiling gethostname v0.4.3
       >    Compiling data-url v0.3.1
       >    Compiling sys-locale v0.3.1
       >    Compiling minisign-verify v0.2.1
       >    Compiling tauri-plugin-single-instance v2.0.0-rc.1
       >    Compiling tauri-plugin-localhost v2.0.0-rc.1
       >    Compiling portpicker v0.1.1
       >     Finished `release` profile [optimized] target(s) in 18m 39s
       >     Built application at: /build/source/target/aarch64-unknown-linux-gnu/release/surrealist
       >     Bundling Surrealist_3.0.8_arm64.deb (/build/source/target/aarch64-unknown-linux-gnu/release/bundle/deb/Surrealist_3.0.8_arm64.deb)
       >     Finished 1 bundle at:
       >         /build/source/target/aarch64-unknown-linux-gnu/release/bundle/deb/Surrealist_3.0.8_arm64.deb
       >
       >     Error A public key has been found, but no private key. Make sure to set `TAURI_SIGNING_PRIVATE_KEY` environment variable.
       For full logs, run 'nix log /nix/store/rrjag84p9igabh9d4spsssj32n02r91b-surrealist-3.0.8.drv'.
error: builder for '/nix/store/zcv933miv9mn0pqca41725p37vynawk0-wealthfolio-1.0.22.drv' failed with exit code 1;
       last 25 log lines:
       >    Compiling fastrand v2.1.1
       >    Compiling byte-unit v5.1.4
       >    Compiling rayon v1.10.0
       >    Compiling tempfile v3.12.0
       >    Compiling open v5.3.0
       >    Compiling tar v0.4.42
       >    Compiling csv v1.3.0
       >    Compiling yahoo_finance_api v2.4.0
       >    Compiling wealthfolio-app v1.0.22 (/build/source/src-tauri)
       >    Compiling dashmap v6.1.0
       >    Compiling fern v0.7.0
       >    Compiling async-trait v0.1.83
       >    Compiling shared_child v1.0.1
       >    Compiling os_pipe v1.2.1
       >    Compiling minisign-verify v0.2.2
       >    Compiling dotenvy v0.15.7
       >    Compiling diesel v2.2.4
       >    Compiling rusqlite v0.32.1
       >    Compiling diesel_migrations v2.2.0
       >    Compiling wealthfolio_core v1.0.22 (/build/source/src-core)
       >     Finished `release` profile [optimized] target(s) in 18m 43s
       >     Built application at: /build/source/target/aarch64-unknown-linux-gnu/release/Wealthfolio
       >     Bundling Wealthfolio_1.0.22_arm64.deb (/build/source/target/aarch64-unknown-linux-gnu/release/bundle/deb/Wealthfolio_1.0.22_arm64.deb)
       >     Error failed to bundle project:
       >     - Unable to find a bundled project for the updater
       For full logs, run 'nix log /nix/store/zcv933miv9mn0pqca41725p37vynawk0-wealthfolio-1.0.22.drv'.
```
---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- alcom
- cinny-desktop
- slimevr

  :white_check_mark: 8 packages built:

- cargo-tauri
- cargo-tauri_1
- en-croissant
- gg-jj
- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- restic-browser
