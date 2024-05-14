From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cramjam: 2.8.2 -> 2.8.3
Date: Tue, 14 May 2024 08:58:22 +0000
Message-ID: <311584.c2109653654@nixpkgs.nixlore.dev>
In-Reply-To: <311584@nixpkgs.nixlore.dev>
References: <311584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311584#issuecomment-2109653654
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, it does build python312Packages.cramjam when build standalone, but not when run through nixpkgs-review

```
raghavsood@r-mbp-a15> nix-build -A python312Packages.cramjam                                                                                                                                                                   ~/r/local/dev/github.com/RaghavSood/nixpkgs
this derivation will be built:
  /nix/store/s2y9hl5bk5kfc715818342b3faqb8wxh-python3.12-cramjam-2.8.3.drv
building '/nix/store/s2y9hl5bk5kfc715818342b3faqb8wxh-python3.12-cramjam-2.8.3.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/yzq95b87wq7rk22x2ipdsffcq3ypgrjw-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/8pn5wxv43ab00bqgn14sq9sj7drd6yzb-cargo-deps-vendor.tar.gz
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/rustfmt.toml
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/source/Cargo.lock and /private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/cargo-deps-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing maturinBuildHook
/private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/source/cramjam-python /private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/source
++ env CC_AARCH64_APPLE_DARWIN=/nix/store/xzhppl1kydagd12hpymdr077in85015c-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/xzhppl1kydagd12hpymdr077in85015c-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/xzhppl1kydagd12hpymdr077in85015c-clang-wrapper-16.0.6/bin/cc CC_AARCH64_APPLE_DARWIN=/nix/store/xzhppl1kydagd12hpymdr077in85015c-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/xzhppl1kydagd12hpymdr077in85015c-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/xzhppl1kydagd12hpymdr077in85015c-clang-wrapper-16.0.6/bin/cc CARGO_BUILD_TARGET=aarch64-apple-darwin HOST_CC=/nix/store/xzhppl1kydagd12hpymdr077in85015c-clang-wrapper-16.0.6/bin/cc HOST_CXX=/nix/store/xzhppl1kydagd12hpymdr077in85015c-clang-wrapper-16.0.6/bin/c++ maturin build --jobs=8 --frozen --target aarch64-apple-darwin --manylinux off --strip --release
🔗 Found pyo3 bindings
🐍 Found CPython 3.12 at /nix/store/2r8fbgpabanb42zbdm4lngayc35wby8i-python3-3.12.3/bin/python3
   Compiling libc v0.2.153
   Compiling target-lexicon v0.12.14
   Compiling pkg-config v0.3.30
   Compiling once_cell v1.19.0
   Compiling autocfg v1.1.0
   Compiling proc-macro2 v1.0.78
   Compiling unicode-ident v1.0.12
   Compiling cfg-if v1.0.0
   Compiling zstd-safe v7.0.0
   Compiling alloc-no-stdlib v2.0.4
   Compiling lock_api v0.4.11
   Compiling parking_lot_core v0.9.9
   Compiling crc32fast v1.4.0
   Compiling alloc-stdlib v0.2.2
   Compiling memoffset v0.9.0
   Compiling smallvec v1.13.1
   Compiling adler v1.0.2
   Compiling heck v0.4.1
   Compiling portable-atomic v1.6.0
   Compiling quote v1.0.35
   Compiling snap v1.1.1
   Compiling scopeguard v1.2.0
   Compiling syn v2.0.52
   Compiling miniz_oxide v0.7.2
   Compiling brotli-decompressor v2.5.1
   Compiling pyo3-build-config v0.20.3
   Compiling flate2 v1.0.28
   Compiling jobserver v0.1.28
   Compiling cc v1.0.90
   Compiling brotli v3.4.0
   Compiling parking_lot v0.12.1
   Compiling unindent v0.2.3
   Compiling indoc v2.0.4
   Compiling zstd-sys v2.0.9+zstd.1.5.5
   Compiling lz4-sys v1.9.4
   Compiling bzip2-sys v0.1.11+1.0.8
   Compiling libdeflate-sys v1.19.3
   Compiling lzma-sys v0.1.20
   Compiling pyo3-ffi v0.20.3
   Compiling pyo3 v0.20.3
   Compiling pyo3-macros-backend v0.20.3
   Compiling cramjam-python v2.8.3 (/private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/source/cramjam-python)
   Compiling pyo3-macros v0.20.3
   Compiling bzip2 v0.4.4
   Compiling libdeflater v1.19.3
   Compiling lz4 v1.24.0
   Compiling zstd v0.13.0
   Compiling xz2 v0.1.7
   Compiling libcramjam v0.3.0
    Finished release [optimized] target(s) in 43.37s
📦 Built wheel for CPython 3.12 to /private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/source/target/wheels/cramjam-2.8.3-cp312-cp312-macosx_11_0_arm64.whl
/private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/source
Finished maturinBuildHook
buildPhase completed in 44 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cramjam-2.8.3-cp312-cp312-macosx_11_0_arm64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed cramjam-2.8.3-cp312-cp312-macosx_11_0_arm64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/ in /nix/store/6c93yimc1qpvnlpzqhbias4grd1fx0a9-python3.12-cramjam-2.8.3...
patching script interpreter paths in /nix/store/6c93yimc1qpvnlpzqhbias4grd1fx0a9-python3.12-cramjam-2.8.3
stripping (with command strip and flags -S) in  /nix/store/6c93yimc1qpvnlpzqhbias4grd1fx0a9-python3.12-cramjam-2.8.3/lib
checking for references to /private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/ in /nix/store/r4zbcdvkszd6lf8ylh8bskddib7wbcv2-python3.12-cramjam-2.8.3-dist...
patching script interpreter paths in /nix/store/r4zbcdvkszd6lf8ylh8bskddib7wbcv2-python3.12-cramjam-2.8.3-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cramjam
Running phase: pytestXdistHook
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.12.3, pytest-8.1.1, pluggy-1.4.0
rootdir: /private/tmp/nix-build-python3.12-cramjam-2.8.3.drv-0/source/cramjam-python
configfile: pyproject.toml
plugins: hypothesis-6.100.1, xdist-3.5.0
8 workers [645 items]  m
........................................................................ [ 11%]
........................................................................ [ 22%]
......................................................................... [ 33%]
........................................................................ [ 44%]
........................................................................ [ 55%]
........................................................................ [ 67%]
........................................................................ [ 78%]
........................................................................ [ 89%]
....................................................................     [100%]
============================= 645 passed in 8.34s ==============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/6c93yimc1qpvnlpzqhbias4grd1fx0a9-python3.12-cramjam-2.8.3
```
