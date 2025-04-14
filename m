From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zluda: fails to build
Date: Mon, 14 Apr 2025 12:17:28 +0000
Message-ID: <390469.c2801522781@nixpkgs.nixlore.dev>
In-Reply-To: <390469@nixpkgs.nixlore.dev>
References: <390469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390469#issuecomment-2801522781
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also isn't building for me on Unstable, different error message.

log
building '/nix/store/1vbsg0qal9zqpm6cjcmi9ynsdc934xr8-zluda-4-unstable-2025-01-28.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/161fgm67dl6jy5wzsw26dn1hf0dscn6m-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/zluda-4-unstable-2025-01-28-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./ext/llvm-project/llvm/cmake/config.guess
Running phase: configurePhase
Running phase: buildPhase
   Compiling proc-macro2 v1.0.92
   Compiling unicode-ident v1.0.13
   Compiling serde v1.0.217
   Compiling camino v1.1.9
   Compiling semver v1.0.23
   Compiling thiserror v2.0.11
   Compiling serde_json v1.0.137
   Compiling itoa v1.0.14
   Compiling ryu v1.0.18
   Compiling memchr v2.7.4
   Compiling quote v1.0.37
   Compiling syn v2.0.89
   Compiling serde_derive v1.0.217
   Compiling thiserror-impl v2.0.11
   Compiling bpaf_derive v0.5.13
   Compiling bpaf v0.9.15
   Compiling cargo-platform v0.1.9
   Compiling cargo_metadata v0.19.1
   Compiling xtask v0.0.0 (/build/source/xtask)
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 20.43s
     Running `target/x86_64-unknown-linux-gnu/debug/xtask --release`
   Compiling proc-macro2 v1.0.92
   Compiling unicode-ident v1.0.13
   Compiling lazy_static v1.5.0
   Compiling shlex v1.3.0
   Compiling syn v1.0.109
   Compiling anyhow v1.0.89
   Compiling libc v0.2.159
   Compiling semver v1.0.23
   Compiling version_check v0.9.5
   Compiling regex-lite v0.1.6
   Compiling cc v1.1.24
   Compiling serde v1.0.217
   Compiling beef v0.5.2
   Compiling regex-syntax v0.8.5
   Compiling fnv v1.0.7
   Compiling proc-macro-error-attr v1.0.4
   Compiling unicode-segmentation v1.12.0
   Compiling rustc-hash v2.0.0
   Compiling thiserror v1.0.64
   Compiling unicode-xid v0.2.6
   Compiling bitflags v2.6.0
   Compiling quote v1.0.37
   Compiling cmake v0.1.51
   Compiling hip_runtime-sys v0.0.0 (/build/source/ext/hip_runtime-sys)
   Compiling rustversion v1.0.17
   Compiling syn v2.0.89
   Compiling convert_case v0.6.0
   Compiling proc-macro-error v1.0.4
   Compiling either v1.13.0
   Compiling rustc-hash v1.1.0
   Compiling llvm-sys v170.2.0
   Compiling llvm_zluda v0.1.0 (/build/source/llvm_zluda)
   Compiling lz4-sys v1.11.1+lz4-1.10.0
   Compiling memchr v2.7.4
   Compiling amd_comgr-sys v0.0.0 (/build/source/ext/amd_comgr-sys)
   Compiling bitflags v1.3.2
   Compiling winnow v0.6.20
   Compiling rustix v0.38.37
   Compiling heck v0.5.0
   Compiling paste v1.0.15
   Compiling aho-corasick v1.1.3
   Compiling half v1.8.3
   Compiling toml v0.5.11
   Compiling strum v0.26.3
   Compiling linux-raw-sys v0.4.14
   Compiling logos-codegen v0.14.2
   Compiling ptx_parser_macros_impl v0.0.0 (/build/source/ptx_parser_macros_impl)
   Compiling proc-macro-crate v0.1.5
   Compiling quick-error v1.2.3
   Compiling byteorder v1.5.0
   Compiling bit-vec v0.6.3
   Compiling scroll_derive v0.10.5
   Compiling thiserror-impl v1.0.64
   Compiling derive_more-impl v1.0.0
   Compiling logos-derive v0.14.2
   Compiling logos v0.14.2
   Compiling cuda_base v0.0.0 (/build/source/cuda_base)
   Compiling ptx_parser_macros v0.0.0 (/build/source/ptx_parser_macros)
   Compiling derive_more v1.0.0
   Compiling strum_macros v0.26.4
   Compiling cuda_types v0.0.0 (/build/source/cuda_types)
   Compiling ptx_parser v0.0.0 (/build/source/ptx_parser)
warning: elided lifetime has a name
   --> ptx_parser/src/lib.rs:287:59
    |
287 | pub fn parse_for_errors<'input>(text: &'input str) -> Vec<PtxError> {
    |                         ------                            ^^^^^^^^ this elided lifetime gets resolved as `'input`
    |                         |
    |                         lifetime `'input` declared here
    |
    = note: `#[warn(elided_named_lifetimes)]` on by default

warning: elided lifetime has a name
   --> ptx_parser/src/lib.rs:310:46
    |
308 | fn lex_with_span_unchecked<'input>(
    |                            ------ lifetime `'input` declared here
309 |     text: &'input str,
310 | ) -> (Vec<(Token<'input>, logos::Span)>, Vec<PtxError>) {
    |                                              ^^^^^^^^ this elided lifetime gets resolved as `'input`

warning: elided lifetime has a name
   --> ptx_parser/src/lib.rs:325:38
    |
323 | pub fn parse_module_checked<'input>(
    |                             ------ lifetime `'input` declared here
324 |     text: &'input str,
325 | ) -> Result<ast::Module<'input>, Vec<PtxError>> {
    |                                      ^^^^^^^^ this elided lifetime gets resolved as `'input`

warning: elided lifetime has a name
    --> ptx_parser/src/lib.rs:1197:65
     |
1197 |         fn vector_index<'input>(inp: &'input str) -> Result<u8, PtxError> {
     |                         ------ lifetime `'input` declared here  ^^^^^^^^ this elided lifetime gets resolved as `'input`

   Compiling regex-automata v0.4.8
   Compiling scroll v0.10.2
   Compiling num_enum_derive v0.4.3
   Compiling derivative v2.2.0
   Compiling dynasm v1.2.3
   Compiling memmap2 v0.5.10
   Compiling once_cell v1.20.1
   Compiling fastrand v2.1.1
   Compiling plain v0.2.3
   Compiling cfg-if v1.0.0
   Compiling log v0.4.22
   Compiling goblin v0.4.3
   Compiling num_enum v0.4.3
   Compiling regex v1.11.0
   Compiling tempfile v3.13.0
   Compiling comgr v0.0.0 (/build/source/comgr)
   Compiling zluda_ml v0.0.0 (/build/source/zluda_ml)
   Compiling dynasmrt v1.2.3
warning: `ptx_parser` (lib) generated 4 warnings
   Compiling ptx v0.0.0 (/build/source/ptx)
   Compiling zluda v0.0.0 (/build/source/zluda)
   Compiling zluda_dump v0.0.0 (/build/source/zluda_dump)
warning: unused variable: `module_text`
   --> zluda_dump/src/trace.rs:228:9
    |
228 |         module_text: &str,
    |         ^^^^^^^^^^^ help: if this is intentional, prefix it with an underscore: `_module_text`
    |
    = note: `#[warn(unused_variables)]` on by default

warning: fields `settings` and `side_by_side_lib` are never read
   --> zluda_dump/src/lib.rs:129:5
    |
128 | struct GlobalDelayedState {
    |        ------------------ fields in this struct
129 |     settings: Settings,
    |     ^^^^^^^^
130 |     libcuda: CudaDynamicFns,
131 |     side_by_side_lib: Option<CudaDynamicFns>,
    |     ^^^^^^^^^^^^^^^^
    |
    = note: `#[warn(dead_code)]` on by default

warning: fields `content` and `kernels_args` are never read
   --> zluda_dump/src/lib.rs:267:5
    |
266 | pub struct ModuleDump {
    |            ---------- fields in this struct
267 |     content: Rc<String>,
    |     ^^^^^^^
268 |     kernels_args: Option<HashMap<String, Vec<usize>>>,
    |     ^^^^^^^^^^^^

warning: enum `AllocLocation` is never used
   --> zluda_dump/src/lib.rs:337:6
    |
337 | enum AllocLocation {
    |      ^^^^^^^^^^^^^

warning: fields `module_content`, `name`, and `arguments` are never read
   --> zluda_dump/src/lib.rs:344:5
    |
343 | pub struct KernelDump {
    |            ---------- fields in this struct
344 |     module_content: Rc<String>,
    |     ^^^^^^^^^^^^^^
345 |     name: String,
    |     ^^^^
346 |     arguments: Option<Vec<usize>>,
    |     ^^^^^^^^^

warning: method `flush` is never used
   --> zluda_dump/src/log.rs:439:8
    |
437 | pub(crate) trait WriteTrailingZeroAware {
    |                  ---------------------- method in this trait
438 |     fn write_zero_aware(&mut self, buf: &[u8]) -> std::io::Result<()>;
439 |     fn flush(&mut self) -> std::io::Result<()>;
    |        ^^^^^

warning: fields `content` and `kernels_args` are never read
   --> zluda_dump/src/trace.rs:189:5
    |
188 | struct ParsedModule {
    |        ------------ fields in this struct
189 |     content: Rc<String>,
    |     ^^^^^^^
190 |     kernels_args: Option<HashMap<String, Vec<usize>>>,
    |     ^^^^^^^^^^^^

warning: `zluda_dump` (lib) generated 7 warnings
    Finished `release` profile [optimized] target(s) in 15m 45s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
buildPhase completed in 16 minutes 7 seconds
Running phase: checkPhase
Executing cargoCheckHook
cargoCheckHook flags: -j 8 --profile release --target x86_64-unknown-linux-gnu --offline --
warning: The package `zluda_dump` provides no linkable target. The compiler might raise an error while compiling `zluda_with`. Consider adding 'dylib' or 'rlib' to key `crate-type` in `zluda_dump`'s Cargo.toml. This warning might turn into a hard error in the future.
   Compiling llvm_zluda v0.1.0 (/build/source/llvm_zluda)
   Compiling lz4-sys v1.11.1+lz4-1.10.0
warning: elided lifetime has a name
   --> ptx_parser/src/lib.rs:287:59
    |
287 | pub fn parse_for_errors<'input>(text: &'input str) -> Vec<PtxError> {
    |                         ------                            ^^^^^^^^ this elided lifetime gets resolved as `'input`
    |                         |
    |                         lifetime `'input` declared here
    |
    = note: `#[warn(elided_named_lifetimes)]` on by default

warning: elided lifetime has a name
   --> ptx_parser/src/lib.rs:310:46
    |
308 | fn lex_with_span_unchecked<'input>(
    |                            ------ lifetime `'input` declared here
309 |     text: &'input str,
310 | ) -> (Vec<(Token<'input>, logos::Span)>, Vec<PtxError>) {
    |                                              ^^^^^^^^ this elided lifetime gets resolved as `'input`

warning: elided lifetime has a name
   --> ptx_parser/src/lib.rs:325:38
    |
323 | pub fn parse_module_checked<'input>(
    |                             ------ lifetime `'input` declared here
324 |     text: &'input str,
325 | ) -> Result<ast::Module<'input>, Vec<PtxError>> {
    |                                      ^^^^^^^^ this elided lifetime gets resolved as `'input`

warning: elided lifetime has a name
    --> ptx_parser/src/lib.rs:1197:65
     |
1197 |         fn vector_index<'input>(inp: &'input str) -> Result<u8, PtxError> {
     |                         ------ lifetime `'input` declared here  ^^^^^^^^ this elided lifetime gets resolved as `'input`

warning: `ptx_parser` (lib) generated 4 warnings
   Compiling zluda_inject v0.0.0 (/build/source/zluda_inject)
   Compiling zluda_redirect v0.0.0 (/build/source/zluda_redirect)
   Compiling zluda_ml v0.0.0 (/build/source/zluda_ml)
error: failed to run custom build command for `llvm_zluda v0.1.0 (/build/source/llvm_zluda)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/llvm_zluda-77d0397131d7b5b4/build-script-build` (exit status: 101)
  --- stdout
  CMAKE_TOOLCHAIN_FILE_x86_64-unknown-linux-gnu = None
  CMAKE_TOOLCHAIN_FILE_x86_64_unknown_linux_gnu = None
  HOST_CMAKE_TOOLCHAIN_FILE = None
  CMAKE_TOOLCHAIN_FILE = None
  CMAKE_GENERATOR_x86_64-unknown-linux-gnu = None
  CMAKE_GENERATOR_x86_64_unknown_linux_gnu = None
  HOST_CMAKE_GENERATOR = None
  CMAKE_GENERATOR = None
  CMAKE_PREFIX_PATH_x86_64-unknown-linux-gnu = None
  CMAKE_PREFIX_PATH_x86_64_unknown_linux_gnu = None
  HOST_CMAKE_PREFIX_PATH = None
  CMAKE_PREFIX_PATH = None
  CMAKE_x86_64-unknown-linux-gnu = None
  CMAKE_x86_64_unknown_linux_gnu = None
  HOST_CMAKE = None
  CMAKE = None
  running: cd "/build/source/target/x86_64-unknown-linux-gnu/release/build/llvm_zluda-c85ce258ad9698fc/out/build" && CMAKE_PREFIX_PATH="" "cmake" "/build/source/llvm_zluda/../ext/llvm-project/llvm" "-DLLVM_ENABLE_WARNINGS=OFF" "-DCMAKE_MSVC_RUNTIME_LIBRARY=MultiThreadedDLL" "-DLLVM_ENABLE_TERMINFO=OFF" "-DLLVM_ENABLE_LIBXML2=OFF" "-DLLVM_ENABLE_LIBEDIT=OFF" "-DLLVM_ENABLE_LIBPFM=OFF" "-DLLVM_ENABLE_ZLIB=OFF" "-DLLVM_ENABLE_ZSTD=OFF" "-DLLVM_INCLUDE_BENCHMARKS=OFF" "-DLLVM_INCLUDE_EXAMPLES=OFF" "-DLLVM_INCLUDE_TESTS=OFF" "-DLLVM_BUILD_TOOLS=OFF" "-DLLVM_TARGETS_TO_BUILD=" "-DLLVM_ENABLE_PROJECTS=" "-DCMAKE_INSTALL_PREFIX=/build/source/target/x86_64-unknown-linux-gnu/release/build/llvm_zluda-c85ce258ad9698fc/out" "-DCMAKE_C_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_C_COMPILER=/nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc" "-DCMAKE_CXX_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_CXX_COMPILER=/nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/c++" "-DCMAKE_ASM_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_ASM_COMPILER=/nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc" "-DCMAKE_BUILD_TYPE=Release"
  -- Native target X86 is not selected; lli will not JIT code
  -- Threads enabled.
  -- Doxygen disabled.
  -- Could NOT find OCaml (missing: OCAMLFIND OCAML_VERSION OCAML_STDLIB_PATH)
  -- Could NOT find OCaml (missing: OCAMLFIND OCAML_VERSION OCAML_STDLIB_PATH)
  -- OCaml bindings disabled.
  -- LLVM host triple: x86_64-pc-linux-gnu
  -- LLVM default target triple:
  -- Building with -fPIC
  -- Could NOT find Git (missing: GIT_EXECUTABLE)
  -- Configuring done (3.4s)
  -- The C compiler identification is GNU 14.2.1
  -- The CXX compiler identification is GNU 14.2.1
  -- The ASM compiler identification is GNU
  -- Found assembler: /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc
  -- Detecting C compiler ABI info
  -- Detecting C compiler ABI info - done
  -- Check for working C compiler: /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc - skipped
  -- Detecting C compile features
  -- Detecting C compile features - done
  -- Detecting CXX compiler ABI info
  -- Detecting CXX compiler ABI info - done
  -- Check for working CXX compiler: /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/c++ - skipped
  -- Detecting CXX compile features
  -- Detecting CXX compile features - done
  -- Configuring incomplete, errors occurred!

  --- stderr
  CMake Deprecation Warning at /build/source/ext/llvm-project/cmake/Modules/CMakePolicy.cmake:6 (cmake_policy):
    The OLD behavior for policy CMP0114 will be removed from a future version
    of CMake.

    The cmake-policies(7) manual explains that the OLD behaviors of all
    policies are deprecated and that a policy should be set to OLD only under
    specific short-term circumstances.  Projects should be ported to the NEW
    behavior and not rely on setting a policy to OLD.
  Call Stack (most recent call first):
    CMakeLists.txt:6 (include)

  CMake Deprecation Warning at /build/source/ext/llvm-project/cmake/Modules/CMakePolicy.cmake:11 (cmake_policy):
    The OLD behavior for policy CMP0116 will be removed from a future version
    of CMake.

    The cmake-policies(7) manual explains that the OLD behaviors of all
    policies are deprecated and that a policy should be set to OLD only under
    specific short-term circumstances.  Projects should be ported to the NEW
    behavior and not rely on setting a policy to OLD.
  Call Stack (most recent call first):
    CMakeLists.txt:6 (include)

  CMake Warning at cmake/modules/VersionFromVCS.cmake:49 (message):
    Git not found.  Version cannot be determined.
  Call Stack (most recent call first):
    CMakeLists.txt:1052 (get_source_info)

  You have changed variables that require your cache to be deleted.
  Configure will be re-run and you may have to reset some variables.
  The following variables have changed:
  CMAKE_C_COMPILER= /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc
  CMAKE_CXX_COMPILER= /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/c++
  CMAKE_ASM_COMPILER= /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc

  CMake Deprecation Warning at /build/source/ext/llvm-project/cmake/Modules/CMakePolicy.cmake:6 (cmake_policy):
    The OLD behavior for policy CMP0114 will be removed from a future version
    of CMake.

    The cmake-policies(7) manual explains that the OLD behaviors of all
    policies are deprecated and that a policy should be set to OLD only under
    specific short-term circumstances.  Projects should be ported to the NEW
    behavior and not rely on setting a policy to OLD.
  Call Stack (most recent call first):
    CMakeLists.txt:6 (include)

  CMake Deprecation Warning at /build/source/ext/llvm-project/cmake/Modules/CMakePolicy.cmake:11 (cmake_policy):
    The OLD behavior for policy CMP0116 will be removed from a future version
    of CMake.

    The cmake-policies(7) manual explains that the OLD behaviors of all
    policies are deprecated and that a policy should be set to OLD only under
    specific short-term circumstances.  Projects should be ported to the NEW
    behavior and not rely on setting a policy to OLD.
  Call Stack (most recent call first):
    CMakeLists.txt:6 (include)

  CMake Error at CMakeLists.txt:90 (message):

    No build type selected.  You need to pass -DCMAKE_BUILD_TYPE=<type> in
    order to configure LLVM.

    Available options are:

      * -DCMAKE_BUILD_TYPE=Release - For an optimized build with no assertions or debug info.
      * -DCMAKE_BUILD_TYPE=Debug - For an unoptimized build with assertions and debug info.
      * -DCMAKE_BUILD_TYPE=RelWithDebInfo - For an optimized build with no assertions but with debug info.
      * -DCMAKE_BUILD_TYPE=MinSizeRel - For a build optimized for size instead of speed.

    Learn more about these options in our documentation at
    https://llvm.org/docs/CMake.html#cmake-build-type

  thread 'main' panicked at /build/zluda-4-unstable-2025-01-28-vendor/cmake-0.1.51/src/lib.rs:1100:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/1vbsg0qal9zqpm6cjcmi9ynsdc934xr8-zluda-4-unstable-2025-01-28.drv' failed with exit code 101;
       last 25 log lines:
       >
       >
       >     No build type selected.  You need to pass -DCMAKE_BUILD_TYPE=<type> in
       >     order to configure LLVM.
       >
       >     Available options are:
       >
       >       * -DCMAKE_BUILD_TYPE=Release - For an optimized build with no assertions or debug info.
       >       * -DCMAKE_BUILD_TYPE=Debug - For an unoptimized build with assertions and debug info.
       >       * -DCMAKE_BUILD_TYPE=RelWithDebInfo - For an optimized build with no assertions but with debug info.
       >       * -DCMAKE_BUILD_TYPE=MinSizeRel - For a build optimized for size instead of speed.
       >
       >     Learn more about these options in our documentation at
       >     https://llvm.org/docs/CMake.html#cmake-build-type
       >
       >
       >
       >
       >   thread 'main' panicked at /build/zluda-4-unstable-2025-01-28-vendor/cmake-0.1.51/src/lib.rs:1100:5:
       >
       >   command did not execute successfully, got: exit status: 1
       >
       >   build script failed, must exit now
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/1vbsg0qal9zqpm6cjcmi9ynsdc934xr8-zluda-4-unstable-2025-01-28.drv
