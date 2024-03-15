From: "aquagarced" <aquagarced@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QtWebEngine fails to compile
Date: Fri, 15 Mar 2024 17:23:31 +0000
Message-ID: <296206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296206
X-GitHub-Login: aquagarced
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am currently attempting to use nix develop so that I can create a python application using pyside6, and every time I attempt to compile the derivations it fails to compile qtwebengine. The error I get at the end of the logs is:

```FAILED: obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_1.o 
/nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/bin/g++ -MMD -MF obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_1.o.d -DUSE_UDEV -DUSE_AURA=1 -DUSE_OZONE=1 -DTOOLKIT_QT -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DV8_INTL_SUPPORT -DV8_USE_EXTERNAL_STARTUP_DATA -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_SHARED_RO_HEAP -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_SHORT_BUILTIN_CALLS -DV8_EXTERNAL_CODE_SPACE -DV8_ENABLE_MAGLEV -DV8_ENABLE_TURBOFAN -DV8_ENABLE_WEBASSEMBLY -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DV8_STATIC_ROOTS -DV8_USE_ZLIB -DV8_ENABLE_WASM_SIMD256_REVEC -DV8_COMPRESS_POINTERS -DV8_COMPRESS_POINTERS_IN_SHARED_CAGE -DV8_31BIT_SMIS_ON_64BIT_ARCH -DV8_ENABLE_SANDBOX -DV8_DEPRECATION_WARNINGS -DCPPGC_CAGED_HEAP -DCPPGC_YOUNG_GENERATION -DCPPGC_POINTER_COMPRESSION -DCPPGC_SLIM_WRITE_BARRIER -DV8_TARGET_ARCH_X64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_LINUX -DUSING_SYSTEM_ICU=1 -DICU_UTIL_DATA_IMPL=ICU_UTIL_DATA_STATIC -I. -Igen -I../../../../../src/3rdparty/chromium -I../../../../../src/3rdparty/chromium/v8 -I../../../../../src/3rdparty/chromium/v8/include -Igen/v8 -Igen/v8/include -Wall -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wno-unused-local-typedefs -Wno-maybe-uninitialized -Wno-deprecated-declarations -fno-delete-null-pointer-checks -Wno-comments -Wno-packed-not-aligned -Wno-dangling-else -Wno-missing-field-initializers -Wno-unused-parameter -Wno-psabi -fno-ident -fno-strict-aliasing --param=ssp-buffer-size=4 -fstack-protector -Wno-unknown-pragmas -Wno-address -Wno-parentheses -Wno-sign-compare -Wno-stringop-overflow -Wno-stringop-overread -Wno-psabi -Wno-multichar -Wno-format-zero-length -funwind-tables -fPIC -pipe -pthread -m64 -msse3 -Wno-builtin-macro-redefined -D__DATE__= -D__TIME__= -D__TIMESTAMP__= -fno-omit-frame-pointer -g0 -fvisibility=hidden -Wno-strict-overflow -Wno-return-type -Wno-int-in-bool-context -Wno-deprecated -O3 -fdata-sections -ffunction-sections -I/nix/store/d2d0cma89lhh1cms3vqvkjvzhqgyfqns-icu4c-73.2-dev/include -I/nix/store/d2d0cma89lhh1cms3vqvkjvzhqgyfqns-icu4c-73.2-dev/include -Wno-narrowing -Wno-class-memaccess -Wno-attributes -Wno-class-memaccess -Wno-subobject-linkage -Wno-invalid-offsetof -Wno-return-type -Wno-deprecated-copy -Wno-deprecated-copy -Wno-expansion-to-defined -std=gnu++20 -fno-exceptions -fno-rtti -fvisibility-inlines-hidden -c gen/v8/torque_generated_initializers_jumbo_1.cc -o obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_1.o1
{standard input}: Assembler messages:  
{standard input}:30360: Warning: end of file not at end of a line; newline inserted  
{standard input}:30411: Error: no such instruction: `mo'  
{standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive  
g++: fatal error: Killed signal terminated program cc1plus  
compilation terminated.  
[11862/30104] CXX obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_2.o
[11863/30104] CXX obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_7.o
[11864/30104] CXX obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_4.o
[11865/30104] CXX obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_6.o
[11866/30104] CXX obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_3.o
[11867/30104] CXX obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_8.o
[11868/30104] CXX obj/v8/torque_generated_initializers/torque_generated_initializers_jumbo_5.o
ninja: build stopped: subcommand failed.
FAILED: src/core/Release/x86_64/QtWebEngineCore.stamp src/core/Release/x86_64/obj/tools/v8_context_snapshot/v8_context_snapshot.stamp src/core/Release/x86_64/QtWebEngineCore /build/qtwebengine-everywhere-src-6.6.2/build/src/core/Release/x86_64/QtWebEngineCore.stamp /build/qtwebengine-everywhere-src-6.6.2/build/src/core/Release/x86_64/obj/tools/v8_context_snapshot/v8_context_snapshot.stamp /build/qtwebengine-everywhere-src-6.6.2/build/src/core/Release/x86_64/QtWebEngineCore 
cd /build/qtwebengine-everywhere-src-6.6.2/build/src/core && /nix/store/d6bvhfhg3aw2lj0nyb08y0ahlj5md6p8-ninja-1.11.1/bin/ninja -j8 -C /build/qtwebengine-everywhere-src-6.6.2/build/src/core/Release/x86_64 QtWebEngineCore
ninja: build stopped: subcommand failed.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make the following flake.nix: 
```
{
inputs.nixpkgs.url = "github:nixos/nixpkgs";
outputs = { self, nixpkgs}:
  let pkgs = nixpkgs.legacyPackages.x86_64-linux;
  in
  {
    devShell.x86_64-linux =
      pkgs.mkShell {
        buildInputs = [
	pkgs.qt6.full
	];
        packages = [
          (pkgs.python311Full.withPackages (python-pkgs: [
              python-pkgs.pyside6
              python-pkgs.shiboken6
              ]
            )
          )
        ];
      };
  };
}
```
2. Run `nix develop`

### Expected behavior
No failure to build

### Notify maintainers

@milahu 
@NickCao 

### Metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.7.7, NixOS, 23.11 (Tapir), 23.11.5060.617579a78725`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296206
