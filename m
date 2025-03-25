From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {jronnet,kclvm,kile-wl,kord}: use fetchCargoVendor
Date: Tue, 25 Mar 2025 06:20:06 +0000
Message-ID: <392689.c2750203793@nixpkgs.nixlore.dev>
In-Reply-To: <392689@nixpkgs.nixlore.dev>
References: <392689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392689#issuecomment-2750203793
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kord fails on darwin.

Could you check?

```
       > error: failed to run custom build command for `coreaudio-sys v0.2.11`
       >
       > Caused by:
       >   process didn't exit successfully: `/private/tmp/nix-build-kord-0.6.1.drv-0/source/target/release/build/coreaudio-sys-136382598db5cb41/build-script-build` (exit status: 101)
       >   --- stdout
       >   cargo:rerun-if-env-changed=COREAUDIO_SDK_PATH
       >   cargo:rustc-link-lib=framework=AudioUnit
       >   cargo:rustc-link-lib=framework=CoreAudio
       >   cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
       >
       >   --- stderr
       >
       >   thread 'main' panicked at /private/tmp/nix-build-kord-0.6.1.drv-0/kord-0.6.1-vendor/proc-macro2-1.0.52/src/fallback.rs:752:9:
       >   "enum_(unnamed_at_/nix/store/3604krq5fl7n3lgidkh10ax4b7nli37i-apple-sdk-11_3/Platforms/MacOSX_platform/Developer/SDKs/MacOSX11_3_sdk/usr/include/MacTypes_h_382_1)" is not a valid Ident
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/n9avfg4xm2w11rj9v8riy1b2pr135g82-kord-0.6.1.drv'.
nix build "github:nixos/nixpkgs/refs/pull/392689/merge#kord" --print-out-path  3.20s user 13.45s system 22% cpu 1:12.51 total
```

https://termbin.com/5cww

EDIT: already broken on master, but I would rather have a fix
