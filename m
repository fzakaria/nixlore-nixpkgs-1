From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasmtime: move to by-name
Date: Thu, 17 Apr 2025 09:09:39 +0000
Message-ID: <399424.patch.21e6718fee66@nixpkgs.nixlore.dev>
In-Reply-To: <399424@nixpkgs.nixlore.dev>
References: <399424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399424/commits/21e6718fee665c9b5b50e3be629126f526a77431
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix          | 87 ++++++++++++++++++
 .../interpreters/wasmtime/default.nix         | 89 -------------------
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 87 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/by-name/wa/wasmtime/package.nix
 delete mode 100644 pkgs/development/interpreters/wasmtime/default.nix

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
new file mode 100644
index 000000000000..13229df9d819
--- /dev/null
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  rustPlatform,
+  cmake,
+  fetchFromGitHub,
+  stdenv,
+}:
+let
+  inherit (stdenv.targetPlatform.rust) cargoShortTarget;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wasmtime";
+  version = "31.0.0";
+
+  src = fetchFromGitHub {
+    owner = "bytecodealliance";
+    repo = "wasmtime";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IQeYmqCXhzWsuufrLKeBI2sw86dXbn7c5DbmcoJTWvo=";
+    fetchSubmodules = true;
+  };
+
+  # Disable cargo-auditable until https://github.com/rust-secure-code/cargo-auditable/issues/124 is solved.
+  auditable = false;
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-zMDpbJoOaKJ974Ln43JtY3f3WOq2dEmdgX9TubYdlow=";
+  cargoBuildFlags = [
+    "--package"
+    "wasmtime-cli"
+    "--package"
+    "wasmtime-c-api"
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  doCheck =
+    with stdenv.buildPlatform;
+    # SIMD tests are only executed on platforms that support all
+    # required processor features (e.g. SSE3, SSSE3 and SSE4.1 on x86_64):
+    # https://github.com/bytecodealliance/wasmtime/blob/v9.0.0/cranelift/codegen/src/isa/x64/mod.rs#L220
+    (isx86_64 -> sse3Support && ssse3Support && sse4_1Support)
+    &&
+      # The dependency `wasi-preview1-component-adapter` fails to build because of:
+      # error: linker `rust-lld` not found
+      !isAarch64;
+
+  postInstall =
+    ''
+      # move libs from out to dev
+      install -d -m 0755 $dev/lib
+      install -m 0644 ''${!outputLib}/lib/* $dev/lib
+      rm -r ''${!outputLib}/lib
+
+      # copy the build.rs generated c-api headers
+      install -d -m0755 $dev/include/wasmtime
+      # https://github.com/rust-lang/cargo/issues/9661
+      install -m0644 \
+        target/${cargoShortTarget}/release/build/wasmtime-c-api-impl-*/out/include/*.h \
+        $dev/include
+      install -m0644 \
+        target/${cargoShortTarget}/release/build/wasmtime-c-api-impl-*/out/include/wasmtime/*.h \
+        $dev/include/wasmtime
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install_name_tool -id \
+        $dev/lib/libwasmtime.dylib \
+        $dev/lib/libwasmtime.dylib
+    '';
+
+  meta = {
+    description = "Standalone JIT-style runtime for WebAssembly, using Cranelift";
+    homepage = "https://wasmtime.dev/";
+    license = lib.licenses.asl20;
+    mainProgram = "wasmtime";
+    maintainers = with lib.maintainers; [
+      ereslibre
+      matthewbauer
+    ];
+    platforms = lib.platforms.unix;
+    changelog = "https://github.com/bytecodealliance/wasmtime/blob/v${finalAttrs.version}/RELEASES.md";
+  };
+})
diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
deleted file mode 100644
index a8d438430d62..000000000000
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  cmake,
-  fetchFromGitHub,
-  Security,
-  stdenv,
-}:
-let
-  inherit (stdenv.targetPlatform.rust) cargoShortTarget;
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "wasmtime";
-  version = "31.0.0";
-
-  src = fetchFromGitHub {
-    owner = "bytecodealliance";
-    repo = "wasmtime";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-IQeYmqCXhzWsuufrLKeBI2sw86dXbn7c5DbmcoJTWvo=";
-    fetchSubmodules = true;
-  };
-
-  # Disable cargo-auditable until https://github.com/rust-secure-code/cargo-auditable/issues/124 is solved.
-  auditable = false;
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-zMDpbJoOaKJ974Ln43JtY3f3WOq2dEmdgX9TubYdlow=";
-  cargoBuildFlags = [
-    "--package"
-    "wasmtime-cli"
-    "--package"
-    "wasmtime-c-api"
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-  nativeBuildInputs = [ cmake ];
-
-  doCheck =
-    with stdenv.buildPlatform;
-    # SIMD tests are only executed on platforms that support all
-    # required processor features (e.g. SSE3, SSSE3 and SSE4.1 on x86_64):
-    # https://github.com/bytecodealliance/wasmtime/blob/v9.0.0/cranelift/codegen/src/isa/x64/mod.rs#L220
-    (isx86_64 -> sse3Support && ssse3Support && sse4_1Support)
-    &&
-      # The dependency `wasi-preview1-component-adapter` fails to build because of:
-      # error: linker `rust-lld` not found
-      !isAarch64;
-
-  postInstall =
-    ''
-      # move libs from out to dev
-      install -d -m 0755 $dev/lib
-      install -m 0644 ''${!outputLib}/lib/* $dev/lib
-      rm -r ''${!outputLib}/lib
-
-      # copy the build.rs generated c-api headers
-      install -d -m0755 $dev/include/wasmtime
-      # https://github.com/rust-lang/cargo/issues/9661
-      install -m0644 \
-        target/${cargoShortTarget}/release/build/wasmtime-c-api-impl-*/out/include/*.h \
-        $dev/include
-      install -m0644 \
-        target/${cargoShortTarget}/release/build/wasmtime-c-api-impl-*/out/include/wasmtime/*.h \
-        $dev/include/wasmtime
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install_name_tool -id \
-        $dev/lib/libwasmtime.dylib \
-        $dev/lib/libwasmtime.dylib
-    '';
-
-  meta = {
-    description = "Standalone JIT-style runtime for WebAssembly, using Cranelift";
-    homepage = "https://wasmtime.dev/";
-    license = lib.licenses.asl20;
-    mainProgram = "wasmtime";
-    maintainers = with lib.maintainers; [
-      ereslibre
-      matthewbauer
-    ];
-    platforms = lib.platforms.unix;
-    changelog = "https://github.com/bytecodealliance/wasmtime/blob/v${finalAttrs.version}/RELEASES.md";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 786bf3f50164..b03d00299fbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19449,10 +19449,6 @@ with pkgs;
     nanoizeNewlib = true;
   };
 
-  wasmtime = callPackage ../development/interpreters/wasmtime {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   wfuzz = with python3Packages; toPythonApplication wfuzz;
 
   kodelife = callPackage ../applications/graphics/kodelife {
