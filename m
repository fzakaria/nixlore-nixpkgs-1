From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.uproot: 5.5.2 -> 5.6.0
Date: Mon, 10 Mar 2025 16:15:34 +0000
Message-ID: <388725.c2711126502@nixpkgs.nixlore.dev>
In-Reply-To: <388725@nixpkgs.nixlore.dev>
References: <388725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388725#issuecomment-2711126502
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin with:
```
error: failed to run custom build command for `coreaudio-sys v0.2.16`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-rebels-in-the-sky-1.0.29.drv-1/source/target/release/build/coreaudio-sys-db74d4fbca948a99/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=COREAUDIO_SDK_PATH
  cargo:rustc-link-lib=framework=AudioUnit
  cargo:rustc-link-lib=framework=CoreAudio
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS

  --- stderr
  thread 'main' panicked at /private/tmp/nix-build-rebels-in-the-sky-1.0.29.drv-1/rebels-in-the-sky-1.0.29-vendor/bindgen-0.70.1/lib.rs:622:27:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

EDIT: posted this comment on the wrong PR. This one is working fine.
