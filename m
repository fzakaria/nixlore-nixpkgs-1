From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.duckduckgo-search
Date: Sun, 09 Feb 2025 14:20:03 +0000
Message-ID: <380636.c2646324773@nixpkgs.nixlore.dev>
In-Reply-To: <380636@nixpkgs.nixlore.dev>
References: <380636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380636#issuecomment-2646324773
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is old version of python package `primp`. I tried to override it locally but got a Rust error which I don't know how to fix:

```nix
  python = python3.override {
    packageOverrides = self: super: {
      primp = super.primp.overridePythonAttrs (old: rec {
        version = "0.12.0";

        src = fetchFromGitHub {
          owner = "deedy5";
          repo = "primp";
          tag = "v${version}";
          hash = "sha256-yzcrUER+NiDfSjJ3my45IS+2GmeusvJgyX5nFSaqFUk=";
        };

        cargoDeps = rustPlatform.fetchCargoVendor {
          inherit src;
          name = "${old.pname}-${version}";
          hash = "sha256-gCNnP0B0D6AJ1L/E6sQKASx8BbSJU5jTNia+tL2USvU=";
        };
      });

      duckduckgo-search = super.duckduckgo-search.overridePythonAttrs (old: rec {
        version = "7.3.2";
        src = super.fetchPypi {
          inherit version;
          pname = "duckduckgo_search";
          hash = "sha256-v6/62NpHbe6vEOEBZpHqpyTevqgLYZjWPId/LyNvgBg=";
        };
        dependencies = [
          super.click
          super.lxml
          self.primp
        ];
      });
    };
  };
```

the error I got:

```
   Compiling icu_locid v1.5.0
   Compiling icu_provider v1.5.0
   Compiling icu_locid_transform v1.5.0
   Compiling boring-sys2 v4.15.0
   Compiling icu_properties v1.5.1
error: failed to run custom build command for `boring-sys2 v4.15.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/boring-sys2-d0ca265b26c4c586/build-script-main` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=BORING_BSSL_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=BORING_BSSL_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_BORING_BSSL_PATH
  cargo:rerun-if-env-changed=BORING_BSSL_PATH
  cargo:rerun-if-env-changed=BORING_BSSL_INCLUDE_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=BORING_BSSL_INCLUDE_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_BORING_BSSL_INCLUDE_PATH
  cargo:rerun-if-env-changed=BORING_BSSL_INCLUDE_PATH
  cargo:rerun-if-env-changed=BORING_BSSL_SOURCE_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=BORING_BSSL_SOURCE_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_BORING_BSSL_SOURCE_PATH
  cargo:rerun-if-env-changed=BORING_BSSL_SOURCE_PATH
  cargo:rerun-if-env-changed=BORING_BSSL_PRECOMPILED_BCM_O_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=BORING_BSSL_PRECOMPILED_BCM_O_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_BORING_BSSL_PRECOMPILED_BCM_O
  cargo:rerun-if-env-changed=BORING_BSSL_PRECOMPILED_BCM_O
  cargo:rerun-if-env-changed=BORING_BSSL_ASSUME_PATCHED_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=BORING_BSSL_ASSUME_PATCHED_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_BORING_BSSL_ASSUME_PATCHED
  cargo:rerun-if-env-changed=BORING_BSSL_ASSUME_PATCHED
  cargo:rerun-if-env-changed=BORING_BSSL_SYSROOT_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=BORING_BSSL_SYSROOT_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_BORING_BSSL_SYSROOT
  cargo:rerun-if-env-changed=BORING_BSSL_SYSROOT
  cargo:rerun-if-env-changed=BORING_BSSL_COMPILER_EXTERNAL_TOOLCHAIN_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=BORING_BSSL_COMPILER_EXTERNAL_TOOLCHAIN_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_BORING_BSSL_COMPILER_EXTERNAL_TOOLCHAIN
  cargo:rerun-if-env-changed=BORING_BSSL_COMPILER_EXTERNAL_TOOLCHAIN
  cargo:rerun-if-env-changed=DEBUG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=DEBUG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_DEBUG
  cargo:rerun-if-env-changed=DEBUG
  cargo:rerun-if-env-changed=OPT_LEVEL_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=OPT_LEVEL_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_OPT_LEVEL
  cargo:rerun-if-env-changed=OPT_LEVEL
  cargo:rerun-if-env-changed=ANDROID_NDK_HOME_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=ANDROID_NDK_HOME_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_ANDROID_NDK_HOME
  cargo:rerun-if-env-changed=ANDROID_NDK_HOME
  cargo:rerun-if-env-changed=CMAKE_TOOLCHAIN_FILE_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=CMAKE_TOOLCHAIN_FILE_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_CMAKE_TOOLCHAIN_FILE
  cargo:rerun-if-env-changed=CMAKE_TOOLCHAIN_FILE
  cargo:rerun-if-env-changed=BORING_BSSL_RUST_CPPLIB_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=BORING_BSSL_RUST_CPPLIB_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_BORING_BSSL_RUST_CPPLIB
  cargo:rerun-if-env-changed=BORING_BSSL_RUST_CPPLIB

  --- stderr
  thread 'main' panicked at /build/primp-0.12.0-vendor/boring-sys2-4.15.0/build/config.rs:102:13:
  precompiled BoringSSL was provided, so FIPS configuration or optional patches can't be applied
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_ENVIRONMENT_SIGNATURE="cpython-3.12-64bit" PYO3_PYTHON="/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12" PYTHON_SYS_EXECUTABLE="/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12" "cargo" "rustc" "--jobs" "32" "--features" "pyo3/extension-module" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/Cargo.toml" "--release" "--lib" "--" "-C" "strip=symbols"`
```
