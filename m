From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bloaty: moved to by-name
Date: Mon, 23 Sep 2024 04:35:54 +0000
Message-ID: <343872.patch.dc4a4b2ad0e7@nixpkgs.nixlore.dev>
In-Reply-To: <343872@nixpkgs.nixlore.dev>
References: <343872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343872/commits/dc4a4b2ad0e7ad11a4a969d65ce9ced5f1fa2b03
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloaty/package.nix        | 91 +++++++++++++++++++++++
 pkgs/development/tools/bloaty/default.nix | 91 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 91 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/by-name/bl/bloaty/package.nix
 delete mode 100644 pkgs/development/tools/bloaty/default.nix

diff --git a/pkgs/by-name/bl/bloaty/package.nix b/pkgs/by-name/bl/bloaty/package.nix
new file mode 100644
index 000000000000..fab4550cbdb0
--- /dev/null
+++ b/pkgs/by-name/bl/bloaty/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  zlib,
+  fetchFromGitHub,
+  re2,
+  abseil-cpp,
+  protobuf,
+  capstone,
+  gtest,
+  pkg-config,
+  lit,
+  llvmPackages_16,
+}:
+let
+  # Old vendored package which has no other use than here, so not packaged in nixpkgs.
+  demumble = fetchFromGitHub {
+    owner = "nico";
+    repo = "demumble";
+    rev = "01098eab821b33bd31b9778aea38565cd796aa85";
+    hash = "sha256-605SsXd7TSdm3BH854ChHIZbOXcHI/n8RN+pFMz4Ex4=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "bloaty";
+  version = "1.1-unstable-2024-09-23";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "bloaty";
+    rev = "0c89acd7e8b9d91fd1e9c8c129be627b4e47f1ea";
+    hash = "sha256-txZDPytWnkjkiVkPL2SWLwCPEtVvqoI/MVRvbJ2kBGw=";
+  };
+
+  cmakeFlags = [
+    "-DLIT_EXECUTABLE=${lit}/bin/lit"
+    "-DFILECHECK_EXECUTABLE=${llvmPackages_16.libllvm}/bin/FileCheck"
+    "-DYAML2OBJ_EXECUTABLE=${llvmPackages_16.libllvm}/bin/yaml2obj"
+  ];
+
+  postPatch = ''
+    # Build system relies on some of those source files
+    rm -rf third_party/googletest third_party/abseil-cpp third_party/demumble
+    ln -s ${gtest.src} third_party/googletest
+    ln -s ${abseil-cpp.src} third_party/abseil-cpp
+    ln -s ${demumble} third_party/demumble
+    substituteInPlace CMakeLists.txt \
+      --replace "find_package(Python COMPONENTS Interpreter)" "" \
+      --replace "if(Python_FOUND AND LIT_EXECUTABLE" "if(LIT_EXECUTABLE" \
+      --replace "COMMAND \''\${Python_EXECUTABLE} \''\${LIT_EXECUTABLE}" "COMMAND \''\${LIT_EXECUTABLE}"
+    # wasm test fail. Possibly due to LLVM version < 17. See https://github.com/google/bloaty/pull/354
+    rm -rf tests/wasm
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    zlib
+    re2
+    abseil-cpp
+    protobuf
+    capstone
+    gtest
+    lit
+    llvmPackages_16.libllvm
+  ];
+
+  doCheck = true;
+
+  postCheck = ''
+    # These lit tests need to be build seperatly.
+    # See https://github.com/google/bloaty/blob/main/tests/README.md
+    cmake --build . --target check-bloaty
+  '';
+  installPhase = ''
+    install -Dm755 {.,$out/bin}/bloaty
+  '';
+
+  meta = {
+    description = "Size profiler for binaries";
+    mainProgram = "bloaty";
+    homepage = "https://github.com/google/bloaty";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
diff --git a/pkgs/development/tools/bloaty/default.nix b/pkgs/development/tools/bloaty/default.nix
deleted file mode 100644
index fab4550cbdb0..000000000000
--- a/pkgs/development/tools/bloaty/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  zlib,
-  fetchFromGitHub,
-  re2,
-  abseil-cpp,
-  protobuf,
-  capstone,
-  gtest,
-  pkg-config,
-  lit,
-  llvmPackages_16,
-}:
-let
-  # Old vendored package which has no other use than here, so not packaged in nixpkgs.
-  demumble = fetchFromGitHub {
-    owner = "nico";
-    repo = "demumble";
-    rev = "01098eab821b33bd31b9778aea38565cd796aa85";
-    hash = "sha256-605SsXd7TSdm3BH854ChHIZbOXcHI/n8RN+pFMz4Ex4=";
-  };
-in
-stdenv.mkDerivation {
-  pname = "bloaty";
-  version = "1.1-unstable-2024-09-23";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "bloaty";
-    rev = "0c89acd7e8b9d91fd1e9c8c129be627b4e47f1ea";
-    hash = "sha256-txZDPytWnkjkiVkPL2SWLwCPEtVvqoI/MVRvbJ2kBGw=";
-  };
-
-  cmakeFlags = [
-    "-DLIT_EXECUTABLE=${lit}/bin/lit"
-    "-DFILECHECK_EXECUTABLE=${llvmPackages_16.libllvm}/bin/FileCheck"
-    "-DYAML2OBJ_EXECUTABLE=${llvmPackages_16.libllvm}/bin/yaml2obj"
-  ];
-
-  postPatch = ''
-    # Build system relies on some of those source files
-    rm -rf third_party/googletest third_party/abseil-cpp third_party/demumble
-    ln -s ${gtest.src} third_party/googletest
-    ln -s ${abseil-cpp.src} third_party/abseil-cpp
-    ln -s ${demumble} third_party/demumble
-    substituteInPlace CMakeLists.txt \
-      --replace "find_package(Python COMPONENTS Interpreter)" "" \
-      --replace "if(Python_FOUND AND LIT_EXECUTABLE" "if(LIT_EXECUTABLE" \
-      --replace "COMMAND \''\${Python_EXECUTABLE} \''\${LIT_EXECUTABLE}" "COMMAND \''\${LIT_EXECUTABLE}"
-    # wasm test fail. Possibly due to LLVM version < 17. See https://github.com/google/bloaty/pull/354
-    rm -rf tests/wasm
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    zlib
-    re2
-    abseil-cpp
-    protobuf
-    capstone
-    gtest
-    lit
-    llvmPackages_16.libllvm
-  ];
-
-  doCheck = true;
-
-  postCheck = ''
-    # These lit tests need to be build seperatly.
-    # See https://github.com/google/bloaty/blob/main/tests/README.md
-    cmake --build . --target check-bloaty
-  '';
-  installPhase = ''
-    install -Dm755 {.,$out/bin}/bloaty
-  '';
-
-  meta = {
-    description = "Size profiler for binaries";
-    mainProgram = "bloaty";
-    homepage = "https://github.com/google/bloaty";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ momeemt ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20802383bd4c..904d190538b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17327,8 +17327,6 @@ with pkgs;
 
   blackmagic = callPackage ../development/embedded/blackmagic { };
 
-  bloaty = callPackage ../development/tools/bloaty { };
-
   bloomrpc = callPackage ../development/web/bloomrpc { };
 
   bloop = callPackage ../development/tools/build-managers/bloop { };
