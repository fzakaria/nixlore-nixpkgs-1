From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tbb_2020: shorten name; move to by-name
Date: Wed, 18 Jun 2025 08:42:46 +0000
Message-ID: <417775.patch.0cc79220a71b@nixpkgs.nixlore.dev>
In-Reply-To: <417775@nixpkgs.nixlore.dev>
References: <417775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417775/commits/0cc79220a71bc30e140f8bf3243e3c36190c8957
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tbb_2020/package.nix      | 130 +++++++++++++++++++++
 pkgs/development/libraries/embree/2.x.nix |   6 +-
 pkgs/development/libraries/tbb/2020_3.nix | 132 ----------------------
 pkgs/top-level/all-packages.nix           |   3 +-
 4 files changed, 134 insertions(+), 137 deletions(-)
 create mode 100644 pkgs/by-name/tb/tbb_2020/package.nix
 delete mode 100644 pkgs/development/libraries/tbb/2020_3.nix

diff --git a/pkgs/by-name/tb/tbb_2020/package.nix b/pkgs/by-name/tb/tbb_2020/package.nix
new file mode 100644
index 000000000000..317594329ba4
--- /dev/null
+++ b/pkgs/by-name/tb/tbb_2020/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchurl,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tbb";
+  version = "2020.3";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "oneapi-src";
+    repo = "oneTBB";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-prO2O5hd+Wz5iA0vfrqmyHFr0Ptzk64so5KpSpvuKmU=";
+  };
+
+  patches = [
+    # Fixes build with Musl.
+    (fetchpatch {
+      url = "https://github.com/openembedded/meta-openembedded/raw/39185eb1d1615e919e3ae14ae63b8ed7d3e5d83f/meta-oe/recipes-support/tbb/tbb/GLIBC-PREREQ-is-not-defined-on-musl.patch";
+      hash = "sha256-Oo5FSBPPBaOziWEBOlRmTmbulExMsAmQWBR5faOj1a0=";
+    })
+
+    # Fixes build with Musl.
+    (fetchpatch {
+      url = "https://github.com/openembedded/meta-openembedded/raw/39185eb1d1615e919e3ae14ae63b8ed7d3e5d83f/meta-oe/recipes-support/tbb/tbb/0001-mallinfo-is-glibc-specific-API-mark-it-so.patch";
+      hash = "sha256-xp8J/il855VTFIKCN/bFtf+vif6HzcVl4t4/L9nW/xk=";
+    })
+
+    # Fixes build with upcoming gcc-13:
+    #  https://github.com/oneapi-src/oneTBB/pull/833
+    (fetchpatch {
+      name = "gcc-13.patch";
+      url = "https://github.com/oneapi-src/oneTBB/pull/833/commits/c18342ba667d1f33f5e9a773aa86b091a9694b97.patch";
+      hash = "sha256-LWgf7Rm6Zp4TJdvMqnAkoAebbVS+WV2kB+4iY6jRka4=";
+    })
+
+    # Fixes build for aarch64-darwin
+    (fetchpatch {
+      name = "aarch64-darwin.patch";
+      url = "https://github.com/oneapi-src/oneTBB/pull/258/commits/86f6dcdc17a8f5ef2382faaef860cfa5243984fe.patch";
+      hash = "sha256-+sNU8yEsVVmQYOCKmlNiyJfKmB/U0GKAmrydwkfrDFQ=";
+    })
+  ];
+
+  nativeBuildInputs = (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      fixDarwinDylibNames
+    ]
+  );
+
+  makeFlags =
+    lib.optionals stdenv.cc.isClang [
+      "compiler=clang"
+    ]
+    ++ (lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) (
+      if stdenv.hostPlatform.isAarch64 then
+        "arch=arm64"
+      else if stdenv.hostPlatform.isx86_64 then
+        "arch=intel64"
+      else if stdenv.hostPlatform.isi686 then
+        "arch=ia32"
+      else
+        throw "Unsupported cross architecture"
+    ));
+
+  # Fix undefined reference errors with version script under LLVM.
+  NIX_LDFLAGS = lib.optionalString (
+    stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
+  ) "--undefined-version";
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp "build/"*release*"/"*${stdenv.hostPlatform.extensions.sharedLibrary}* $out/lib/
+    mv include $out/
+    rm $out/include/index.html
+
+    runHook postInstall
+  '';
+
+  pcTemplate = fetchurl {
+    url = "https://github.com/oneapi-src/oneTBB/raw/478de5b1887c928e52f029d706af6ea640a877be/integration/pkg-config/tbb.pc.in";
+    hash = "sha256-2pCad9txSpNbzac0vp/VY3x7HNySaYkbH3Rx8LK53pI=";
+  };
+
+  postInstall = ''
+    # Generate pkg-config file based on upstream template.
+    # It should not be necessary with tbb after 2021.2.
+    mkdir -p "$out/lib/pkgconfig"
+    substitute "${finalAttrs.pcTemplate}" "$out/lib/pkgconfig/tbb.pc" \
+    --subst-var-by CMAKE_INSTALL_PREFIX "$out" \
+    --subst-var-by CMAKE_INSTALL_LIBDIR "lib" \
+    --subst-var-by CMAKE_INSTALL_INCLUDEDIR "include" \
+    --subst-var-by TBB_VERSION "${finalAttrs.version}" \
+    --subst-var-by TBB_LIB_NAME "tbb"
+  '';
+
+  meta = {
+    description = "Intel Thread Building Blocks C++ Library";
+    homepage = "http://threadingbuildingblocks.org/";
+    license = lib.licenses.asl20;
+    longDescription = ''
+      Intel Threading Building Blocks offers a rich and complete approach to
+      expressing parallelism in a C++ program. It is a library that helps you
+      take advantage of multi-core processor performance without having to be a
+      threading expert. Intel TBB is not just a threads-replacement library. It
+      represents a higher-level, task-based parallelism that abstracts platform
+      details and threading mechanisms for scalability and performance.
+    '';
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      silvanshade
+      thoughtpolice
+      tmarkus
+    ];
+  };
+})
diff --git a/pkgs/development/libraries/embree/2.x.nix b/pkgs/development/libraries/embree/2.x.nix
index b5d6f5a7b8be..b3f775e8a9e2 100644
--- a/pkgs/development/libraries/embree/2.x.nix
+++ b/pkgs/development/libraries/embree/2.x.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   ispc,
-  tbb_2020_3,
+  tbb_2020,
   glfw,
   openimageio_2,
   libjpeg,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     ispc
     # tbb_2021_0 is not backward compatible
-    tbb_2020_3
+    tbb_2020
     glfw
     openimageio_2
     libjpeg
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
         "v(2.*)"
       ];
     };
-    tbb = tbb_2020_3;
+    tbb = tbb_2020;
     tests = {
       inherit (python3Packages) embreex;
     };
diff --git a/pkgs/development/libraries/tbb/2020_3.nix b/pkgs/development/libraries/tbb/2020_3.nix
deleted file mode 100644
index 82101272c395..000000000000
--- a/pkgs/development/libraries/tbb/2020_3.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchurl,
-  fetchFromGitHub,
-  fixDarwinDylibNames,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tbb";
-  version = "2020.3";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "oneapi-src";
-    repo = "oneTBB";
-    rev = "v${version}";
-    sha256 = "prO2O5hd+Wz5iA0vfrqmyHFr0Ptzk64so5KpSpvuKmU=";
-  };
-
-  patches = [
-    # Fixes build with Musl.
-    (fetchpatch {
-      url = "https://github.com/openembedded/meta-openembedded/raw/39185eb1d1615e919e3ae14ae63b8ed7d3e5d83f/meta-oe/recipes-support/tbb/tbb/GLIBC-PREREQ-is-not-defined-on-musl.patch";
-      hash = "sha256-Oo5FSBPPBaOziWEBOlRmTmbulExMsAmQWBR5faOj1a0=";
-    })
-
-    # Fixes build with Musl.
-    (fetchpatch {
-      url = "https://github.com/openembedded/meta-openembedded/raw/39185eb1d1615e919e3ae14ae63b8ed7d3e5d83f/meta-oe/recipes-support/tbb/tbb/0001-mallinfo-is-glibc-specific-API-mark-it-so.patch";
-      hash = "sha256-xp8J/il855VTFIKCN/bFtf+vif6HzcVl4t4/L9nW/xk=";
-    })
-
-    # Fixes build with upcoming gcc-13:
-    #  https://github.com/oneapi-src/oneTBB/pull/833
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/oneapi-src/oneTBB/pull/833/commits/c18342ba667d1f33f5e9a773aa86b091a9694b97.patch";
-      hash = "sha256-LWgf7Rm6Zp4TJdvMqnAkoAebbVS+WV2kB+4iY6jRka4=";
-    })
-
-    # Fixes build for aarch64-darwin
-    (fetchpatch {
-      name = "aarch64-darwin.patch";
-      url = "https://github.com/oneapi-src/oneTBB/pull/258/commits/86f6dcdc17a8f5ef2382faaef860cfa5243984fe.patch";
-      hash = "sha256-+sNU8yEsVVmQYOCKmlNiyJfKmB/U0GKAmrydwkfrDFQ=";
-    })
-  ];
-
-  nativeBuildInputs = (
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      fixDarwinDylibNames
-    ]
-  );
-
-  makeFlags =
-    lib.optionals stdenv.cc.isClang [
-      "compiler=clang"
-    ]
-    ++ (lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) (
-      if stdenv.hostPlatform.isAarch64 then
-        "arch=arm64"
-      else if stdenv.hostPlatform.isx86_64 then
-        "arch=intel64"
-      else if stdenv.hostPlatform.isi686 then
-        "arch=ia32"
-      else
-        throw "Unsupported cross architecture"
-    ));
-
-  # Fix undefined reference errors with version script under LLVM.
-  NIX_LDFLAGS = lib.optionalString (
-    stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
-  ) "--undefined-version";
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib
-    cp "build/"*release*"/"*${stdenv.hostPlatform.extensions.sharedLibrary}* $out/lib/
-    mv include $out/
-    rm $out/include/index.html
-
-    runHook postInstall
-  '';
-
-  postInstall =
-    let
-      pcTemplate = fetchurl {
-        url = "https://github.com/oneapi-src/oneTBB/raw/478de5b1887c928e52f029d706af6ea640a877be/integration/pkg-config/tbb.pc.in";
-        sha256 = "2pCad9txSpNbzac0vp/VY3x7HNySaYkbH3Rx8LK53pI=";
-      };
-    in
-    ''
-      # Generate pkg-config file based on upstream template.
-      # It should not be necessary with tbb after 2021.2.
-      mkdir -p "$out/lib/pkgconfig"
-      substitute "${pcTemplate}" "$out/lib/pkgconfig/tbb.pc" \
-        --subst-var-by CMAKE_INSTALL_PREFIX "$out" \
-        --subst-var-by CMAKE_INSTALL_LIBDIR "lib" \
-        --subst-var-by CMAKE_INSTALL_INCLUDEDIR "include" \
-        --subst-var-by TBB_VERSION "${version}" \
-        --subst-var-by TBB_LIB_NAME "tbb"
-    '';
-
-  meta = with lib; {
-    description = "Intel Thread Building Blocks C++ Library";
-    homepage = "http://threadingbuildingblocks.org/";
-    license = licenses.asl20;
-    longDescription = ''
-      Intel Threading Building Blocks offers a rich and complete approach to
-      expressing parallelism in a C++ program. It is a library that helps you
-      take advantage of multi-core processor performance without having to be a
-      threading expert. Intel TBB is not just a threads-replacement library. It
-      represents a higher-level, task-based parallelism that abstracts platform
-      details and threading mechanisms for scalability and performance.
-    '';
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      silvanshade
-      thoughtpolice
-      tmarkus
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e013fdcda02..a0612a40cd0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6101,11 +6101,10 @@ with pkgs;
 
   swi-prolog-gui = swi-prolog.override { withGui = true; };
 
-  tbb_2020_3 = callPackage ../development/libraries/tbb/2020_3.nix { };
   tbb_2021_11 = callPackage ../development/libraries/tbb { };
   tbb_2022_0 = callPackage ../development/libraries/tbb/2022_0.nix { };
   # many packages still fail with latest version
-  tbb = tbb_2020_3;
+  tbb = tbb_2020;
 
   teyjus = callPackage ../development/compilers/teyjus {
     inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
