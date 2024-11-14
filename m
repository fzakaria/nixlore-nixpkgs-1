From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lima`: 0.22.1 -> 1.0.1 (also fixes `vz`)
Date: Thu, 14 Nov 2024 03:51:43 +0000
Message-ID: <355729.c2475357445@nixpkgs.nixlore.dev>
In-Reply-To: <355729@nixpkgs.nixlore.dev>
References: <355729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355729#issuecomment-2475357445
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355729`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- colima
- lima
```
logs/lima-x86_64-linux.log
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4x0bhvljfhdbd2ff7zvcdaapfqag8s39-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
make: git: No such file or directory
cp config.mk .config
make: git: No such file or directory
# The hostagent must be compiled with CGO_ENABLED=1 so that net.LookupIP() in the DNS server
# calls the native resolver library and not the simplistic version in the Go library.
CGO_ENABLED=1 GOOS=linux GOARCH=amd64 CC=x86_64-linux-gnu-gcc go build -ldflags="-s -w -X github.com/lima-vm/lima/pkg/version.Version=v1.0.1"  -o _output/bin/limactl ./cmd/limactl
# runtime/cgo
cgo: C compiler "x86_64-linux-gnu-gcc" not found: exec: "x86_64-linux-gnu-gcc": executable file not found in $PATH
make: *** [Makefile:231: _output/bin/limactl] Error 1
```
### `x86_64-darwin`

  :x: 1 package failed to build:

- ruffle

  :white_check_mark: 1 package built:

- lima

tail of logs/ruffle-x86_64-darwin.log
```
error: failed to run custom build command for `coreaudio-sys v0.2.15`
 
Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-ruffle-nightly-2024-09-12.drv-0/source/target/release/build/coreaudio-sys-bb62d64a699c4b06/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=COREAUDIO_SDK_PATH
  cargo:rustc-link-lib=framework=AudioUnit
  cargo:rustc-link-lib=framework=CoreAudio
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
 
  --- stderr
  /private/tmp/nix-build-ruffle-nightly-2024-09-12.drv-0/cargo-vendor-dir/coreaudio-sys-0.2.15/coreaudio.h:1:10: fatal error: 'AudioUnit/AudioUnit.h' file not found
  thread 'main' panicked at /private/tmp/nix-build-ruffle-nightly-2024-09-12.drv-0/cargo-vendor-dir/coreaudio-sys-0.2.15/build.rs:162:39:
  unable to generate bindings: ClangDiagnostic("/private/tmp/nix-build-ruffle-nightly-2024-09-12.drv-0/cargo-vendor-dir/coreaudio-sys-0.2.15/coreaudio.h:1:10: fatal error: 'AudioUnit/AudioUnit.h' file not found\n")
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- lima
