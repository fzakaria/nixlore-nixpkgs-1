From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Kanri
Date: Fri, 17 Jan 2025 08:51:42 +0000
Message-ID: <373408.c2597728699@nixpkgs.nixlore.dev>
In-Reply-To: <373408@nixpkgs.nixlore.dev>
References: <373408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373408#issuecomment-2597728699
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I have so far and it fails at the last step with the following error
```nix
error: builder for '/nix/store/09c9xznywbqs2zqgj2dybn539kwg45bj-kanri-app-v0.8.0.drv' failed with exit code 1;
       last 25 log lines:
       >    Compiling auto-launch v0.5.0
       >    Compiling fern v0.6.2
       >    Compiling tauri-plugin-log v0.0.0 (https://github.com/tauri-apps/plugins-workspace?branch=v1#fa8ee1d4)
       >    Compiling tauri-plugin-autostart v0.0.0 (https://github.com/tauri-apps/plugins-workspace?branch=v1#fa8ee1d4)
       >    Compiling tauri-plugin-fs-watch v0.0.0 (https://github.com/tauri-apps/plugins-workspace?branch=v1#fa8ee1d4)
       >    Compiling tauri-plugin-window-state v0.1.1 (https://github.com/tauri-apps/plugins-workspace?branch=v1#fa8ee1d4)
       >    Compiling tauri-plugin-persisted-scope v0.1.3 (https://github.com/tauri-apps/plugins-workspace?branch=v1#fa8ee1d4)
       >    Compiling tauri-plugin-store v0.0.0 (https://github.com/tauri-apps/plugins-workspace?branch=v1#fa8ee1d4)
       >     Finished `release` profile [optimized] target(s) in 10m 25s
       >      Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/kanri-1db25cb9ce8578e7)
       >
       > running 0 tests
       >
       > test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
       >
       > /build/source
       > Finished cargoCheckHook
       > checkPhase completed in 10 minutes 26 seconds
       > Running phase: glibPreInstallPhase
       > Running phase: glibPreInstallPhase
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > Executing tauriInstallHook
       > mv: missing destination file operand after '/nix/store/v3sj8i649xrvq8dxznhkbwclblhmiqvk-kanri-app-v0.8.0'
       > Try 'mv --help' for more information.
       For full logs, run 'nix log /nix/store/09c9xznywbqs2zqgj2dybn539kwg45bj-kanri-app-v0.8.0.drv'.
```
```nix
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  fetchYarnDeps,
  yarnConfigHook,
  yarnBuildHook,
  nodejs,
  cargo-tauri_1,
  pkg-config,
  wrapGAppsHook3,

  openssl,
  libsoup_2_4,
  webkitgtk_4_0,
  glib-networking,

}:

rustPlatform.buildRustPackage rec {
  pname = "kanri";
  version = "app-v0.8.0-unstable-2024-12-16";

  src = fetchFromGitHub {
    owner = "kanriapp";
    repo = "kanri";
    rev = "799915b5d6b99d6348c5dc37f63028c8c05fb49d";
    hash = "sha256-CFMQ1hhDdBd/47B4K17uO0n13fZMJU6KWEAMAiu0NIA=";
  };

  cargoRoot = "src-tauri";
  buildAndTestSubdir = cargoRoot;
  useFetchCargoVendor = true;
  cargoHash = "sha256-Toc6VxbCN6FUia2NGeaZd5PeUogwAUnte0xLvIWqwpM=";

  yarnOfflineCache = fetchYarnDeps {
    yarnLock = src + "/yarn.lock";
    hash = "sha256-87D61B1HjJQOVbdMhvfAaGDfT+2q/NF7CYjL5J6rxuA=";
  };

  postPatch = ''
    # Replace the generate script command with build for easy detection by the build hook
    substituteInPlace package.json \
     --replace-fail '"generate": "nuxt generate"' '"build": "nuxt generate"'
  '';

  nativeBuildInputs = [
    nodejs

    yarnConfigHook
    yarnBuildHook

    cargo-tauri_1.hook

    pkg-config
    wrapGAppsHook3
  ];

  buildInputs = [
    openssl
    libsoup_2_4
    webkitgtk_4_0
    glib-networking
  ];
}
```
