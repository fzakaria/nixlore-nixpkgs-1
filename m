From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salmon: 1.12.1 -> 2.13.0
Date: Fri, 11 Dec 2026 22:52:06 +0000
Message-ID: <601071.patch.fd1396d0201d@nixpkgs.nixlore.dev>
In-Reply-To: <601071@nixpkgs.nixlore.dev>
References: <601071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601071/commits/fd1396d0201dbd24cb71761d274b19613af046f4
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upstream rewrote salmon in Rust; the C++ 1.x branch is legacy
- Drop pufferfish/FQFeeder sources, fix_pufferfish.patch, CMake wiring
- 2.x cannot read 1.x indices; quant.sf and replicates stay drop-in
- License changes from GPL-3.0-only to BSD-3-Clause
- Take over maintenance

https://github.com/COMBINE-lab/salmon/releases/tag/v2.13.0

Assisted-by: opencode:qwen3.8-flash
---
 pkgs/by-name/sa/salmon/fix_pufferfish.patch |  21 ----
 pkgs/by-name/sa/salmon/package.nix          | 124 +++++---------------
 2 files changed, 28 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/sa/salmon/fix_pufferfish.patch

diff --git a/pkgs/by-name/sa/salmon/fix_pufferfish.patch b/pkgs/by-name/sa/salmon/fix_pufferfish.patch
deleted file mode 100644
index 65e64633c096..000000000000
--- a/pkgs/by-name/sa/salmon/fix_pufferfish.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/cmake/SalmonDependencies.cmake b/cmake/SalmonDependencies.cmake
-index b6bebe0..a67571a 100644
---- a/cmake/SalmonDependencies.cmake
-+++ b/cmake/SalmonDependencies.cmake
-@@ -86,6 +86,8 @@ if(ZLIBNG_FOUND)
-   set(SALMON_ZLIB_LIBRARIES ZLIBNG::ZLIBNG)
-   set(ZLIB_INCLUDE_DIR ${ZLIBNG_INCLUDE_DIR})
-   set(ZLIB_LIBRARY ZLIBNG::ZLIBNG)
-+  add_library(zlibstatic ALIAS ${ZLIB_LIBRARY})
-+  message(STATUS "Created zlibstatic alias for pufferfish embedded mode")
- elseif(SALMON_FETCH_MISSING_DEPS)
-   message(STATUS "zlib-ng not found; fetching pinned zlib-ng release in compatibility mode")
-   set(ZLIB_COMPAT ON CACHE BOOL "" FORCE)
-@@ -421,6 +423,7 @@ else()
-   set(SALMON_CURL_LIBRARIES "" CACHE INTERNAL "" FORCE)
- endif()
- if(SALMON_USE_SYSTEM_DEPS)
-+  find_package(OpenSSL REQUIRED)
-   find_package(HTSlib QUIET)
- endif()
- if(HTSlib_FOUND)
diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
index f63e4a0a48ef..cdb4436c36a6 100644
--- a/pkgs/by-name/sa/salmon/package.nix
+++ b/pkgs/by-name/sa/salmon/package.nix
@@ -1,126 +1,58 @@
 {
   lib,
-  stdenv,
-  boost,
-  bzip2,
-  catch2_3,
-  cereal,
-  cmake,
-  curl,
   fetchFromGitHub,
-  htslib,
-  icu,
-  jemalloc,
-  libdeflate,
-  libgff,
-  libiconv,
-  libstaden-read,
-  mimalloc,
-  onetbb,
-  openssl,
+  nix-update-script,
   pkg-config,
-  python3,
+  rustPlatform,
   xz,
-  zlib-ng,
+  zstd,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "salmon";
-  version = "1.12.1";
-
-  # SALMON_PUFFERFISH_GIT_TAG defined in cmake/SalmonDependencies.cmake
-  pufferFishSrc = fetchFromGitHub {
-    owner = "COMBINE-lab";
-    repo = "pufferfish";
-    fetchSubmodules = true;
-    rev = "1c788594cef77f0558b183281f32152e0ed22ba9";
-    hash = "sha256-N9KYmFsl90eY8R1wH1Jbi3nnNld6YVGeQjqoxYxPqtE=";
-  };
-
-  # SALMON_FQFEEDER_GIT_TAG defined in cmake/SalmonDependencies.cmake
-  FQFeederSrc = fetchFromGitHub {
-    owner = "rob-p";
-    repo = "FQFeeder";
-    rev = "f5b08d1002351c192b69048ac9f6cf4c7c116265";
-    hash = "sha256-csRKUdNlEKKHNIvKRRTt79+27LBmnsJpswzBnWtA/XU=";
-  };
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "COMBINE-lab";
     repo = "salmon";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ggFPp6sHPcR4Wq/B0AaMVf0LZVIz+QcvKMNrTfnAY4w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r9zYVhJl3eGE5fP0z4izDXpw8rFxOEbzxi8gq/wGbQM=";
   };
 
-  patches = [ ./fix_pufferfish.patch ];
-
-  postPatch = ''
-    patchShebangs .
+  cargoHash = "sha256-8z7P84LWwQDBwNGFC3zJr8ARR8vSWuvb31AV2nrfg70=";
 
-    substituteInPlace CMakeLists.txt --replace-fail "CMP0167 OLD" "CMP0167 NEW"
-  '';
+  # buildRustPackage exports RUST_LOG="" by default; that silences the CLI's
+  # tracing output, which salmon-cli tests assert on. "info" matches the
+  # binary's own default filter.
+  logLevel = "info";
 
+  # liblzma-sys (via xz2) and zstd-sys link the system libraries via pkg-config
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    (boost.override {
-      enableShared = false;
-      enabledStatic = true;
-    })
-    bzip2
-    catch2_3
-    cereal
-    curl
-    htslib
-    icu
-    jemalloc
-    libdeflate
-    libgff
-    libstaden-read
-    mimalloc
-    onetbb
-    openssl
     xz
-    zlib-ng
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    python3
-  ];
-
-  cmakeFlags = [
-    "-DSALMON_PUFFERFISH_SOURCE_DIR=${finalAttrs.pufferFishSrc}"
-    "-DSALMON_FQFEEDER_SOURCE_DIR=${finalAttrs.FQFeederSrc}"
-    "-DSALMON_FETCH_MISSING_DEPS=OFF"
-  ];
-
-  # These are needed to please htslib
-  env.NIX_LDFLAGS = toString [
-    "-lcrypto"
-    "-ldeflate"
+    zstd
   ];
 
-  strictDeps = true;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Tool for quantifying the expression of transcripts using RNA-seq data";
     mainProgram = "salmon";
     longDescription = ''
       Salmon is a tool for quantifying the expression of transcripts
-      using RNA-seq data. Salmon uses new algorithms (specifically,
-      coupling the concept of quasi-mapping with a two-phase inference
-      procedure) to provide accurate expression estimates very quickly
-      and while using little memory. Salmon performs its inference using
-      an expressive and realistic model of RNA-seq data that takes into
-      account experimental attributes and biases commonly observed in
-      real RNA-seq data.
+      using RNA-seq data. It couples selective alignment with a
+      two-phase inference procedure to provide accurate expression
+      estimates very quickly and while using little memory. Salmon
+      accounts for experimental attributes and biases commonly
+      observed in real RNA-seq data. The 2.x line is a from-scratch
+      Rust reimplementation of the original C++ salmon: outputs keep
+      the same formats, but indices built with salmon 1.x must be
+      rebuilt.
     '';
     homepage = "https://combine-lab.github.io/salmon";
-    downloadPage = "https://github.com/COMBINE-lab/salmon/releases";
-    changelog = "https://github.com/COMBINE-lab/salmon/releases/tag/" + "v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
+    changelog = "https://github.com/COMBINE-lab/salmon/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.mimame ];
   };
 })
