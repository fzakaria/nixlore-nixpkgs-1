From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] liblapack: migrate to by-name
Date: Mon, 03 Jun 2024 01:48:17 +0000
Message-ID: <316780.patch.4350f8ea05e0@nixpkgs.nixlore.dev>
In-Reply-To: <316780@nixpkgs.nixlore.dev>
References: <316780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316780/commits/4350f8ea05e06b81f2b76f0323eeabe749ebec0a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblapack/package.nix         | 83 +++++++++++++++++++
 .../science/math/liblapack/default.nix        | 83 -------------------
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 84 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/by-name/li/liblapack/package.nix
 delete mode 100644 pkgs/development/libraries/science/math/liblapack/default.nix

diff --git a/pkgs/by-name/li/liblapack/package.nix b/pkgs/by-name/li/liblapack/package.nix
new file mode 100644
index 000000000000..595ba2aa5713
--- /dev/null
+++ b/pkgs/by-name/li/liblapack/package.nix
@@ -0,0 +1,83 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gfortran
+, cmake
+, shared ? true
+# Compile with ILP64 interface
+, blas64 ? false
+, testers
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liblapack";
+  version = "3.12.0";
+
+  src = fetchFromGitHub {
+    owner = "Reference-LAPACK";
+    repo = "lapack";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-xn9HL4YF8JPka1gwet5bGGo2k505H3RfWpxkUIYNecQ=";
+  };
+
+  nativeBuildInputs = [ gfortran cmake ];
+
+  # Configure stage fails on aarch64-darwin otherwise, due to either clang 11 or gfortran 10.
+  hardeningDisable = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ "stackprotector" ];
+
+  cmakeFlags = [
+    "-DCMAKE_Fortran_FLAGS=-fPIC"
+    "-DLAPACKE=ON"
+    "-DCBLAS=ON"
+    "-DBUILD_TESTING=ON"
+  ] ++ lib.optional shared "-DBUILD_SHARED_LIBS=ON"
+    ++ lib.optional blas64 "-DBUILD_INDEX64=ON"
+    # Tries to run host platform binaries during the build
+    # Will likely be disabled by default in 3.12, see:
+    # https://github.com/Reference-LAPACK/lapack/issues/757
+    ++ lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) "-DTEST_FORTRAN_COMPILER=OFF";
+
+  passthru = { inherit blas64; };
+
+  postInstall =  let
+    canonicalExtension = if stdenv.hostPlatform.isLinux
+                       then "${stdenv.hostPlatform.extensions.sharedLibrary}.${lib.versions.major finalAttrs.version}"
+                       else stdenv.hostPlatform.extensions.sharedLibrary;
+  in lib.optionalString blas64 ''
+    ln -s $out/lib/liblapack64${canonicalExtension} $out/lib/liblapack${canonicalExtension}
+    ln -s $out/lib/liblapacke64${canonicalExtension} $out/lib/liblapacke${canonicalExtension}
+  '';
+
+  doCheck = true;
+
+  # Some CBLAS related tests fail on Darwin:
+  #  14 - CBLAS-xscblat2 (Failed)
+  #  15 - CBLAS-xscblat3 (Failed)
+  #  17 - CBLAS-xdcblat2 (Failed)
+  #  18 - CBLAS-xdcblat3 (Failed)
+  #  20 - CBLAS-xccblat2 (Failed)
+  #  21 - CBLAS-xccblat3 (Failed)
+  #  23 - CBLAS-xzcblat2 (Failed)
+  #  24 - CBLAS-xzcblat3 (Failed)
+  #
+  # Upstream issue to track:
+  # * https://github.com/Reference-LAPACK/lapack/issues/440
+  ctestArgs = lib.optionalString stdenv.isDarwin "-E '^(CBLAS-(x[sdcz]cblat[23]))$'";
+
+  checkPhase = ''
+    runHook preCheck
+    ctest ${finalAttrs.ctestArgs}
+    runHook postCheck
+  '';
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = with lib; {
+    description = "Linear Algebra PACKage";
+    homepage = "http://www.netlib.org/lapack/";
+    maintainers = with maintainers; [ markuskowa ];
+    license = licenses.bsd3;
+    pkgConfigModules = [ "lapack" ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/science/math/liblapack/default.nix b/pkgs/development/libraries/science/math/liblapack/default.nix
deleted file mode 100644
index 595ba2aa5713..000000000000
--- a/pkgs/development/libraries/science/math/liblapack/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, gfortran
-, cmake
-, shared ? true
-# Compile with ILP64 interface
-, blas64 ? false
-, testers
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "liblapack";
-  version = "3.12.0";
-
-  src = fetchFromGitHub {
-    owner = "Reference-LAPACK";
-    repo = "lapack";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-xn9HL4YF8JPka1gwet5bGGo2k505H3RfWpxkUIYNecQ=";
-  };
-
-  nativeBuildInputs = [ gfortran cmake ];
-
-  # Configure stage fails on aarch64-darwin otherwise, due to either clang 11 or gfortran 10.
-  hardeningDisable = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ "stackprotector" ];
-
-  cmakeFlags = [
-    "-DCMAKE_Fortran_FLAGS=-fPIC"
-    "-DLAPACKE=ON"
-    "-DCBLAS=ON"
-    "-DBUILD_TESTING=ON"
-  ] ++ lib.optional shared "-DBUILD_SHARED_LIBS=ON"
-    ++ lib.optional blas64 "-DBUILD_INDEX64=ON"
-    # Tries to run host platform binaries during the build
-    # Will likely be disabled by default in 3.12, see:
-    # https://github.com/Reference-LAPACK/lapack/issues/757
-    ++ lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) "-DTEST_FORTRAN_COMPILER=OFF";
-
-  passthru = { inherit blas64; };
-
-  postInstall =  let
-    canonicalExtension = if stdenv.hostPlatform.isLinux
-                       then "${stdenv.hostPlatform.extensions.sharedLibrary}.${lib.versions.major finalAttrs.version}"
-                       else stdenv.hostPlatform.extensions.sharedLibrary;
-  in lib.optionalString blas64 ''
-    ln -s $out/lib/liblapack64${canonicalExtension} $out/lib/liblapack${canonicalExtension}
-    ln -s $out/lib/liblapacke64${canonicalExtension} $out/lib/liblapacke${canonicalExtension}
-  '';
-
-  doCheck = true;
-
-  # Some CBLAS related tests fail on Darwin:
-  #  14 - CBLAS-xscblat2 (Failed)
-  #  15 - CBLAS-xscblat3 (Failed)
-  #  17 - CBLAS-xdcblat2 (Failed)
-  #  18 - CBLAS-xdcblat3 (Failed)
-  #  20 - CBLAS-xccblat2 (Failed)
-  #  21 - CBLAS-xccblat3 (Failed)
-  #  23 - CBLAS-xzcblat2 (Failed)
-  #  24 - CBLAS-xzcblat3 (Failed)
-  #
-  # Upstream issue to track:
-  # * https://github.com/Reference-LAPACK/lapack/issues/440
-  ctestArgs = lib.optionalString stdenv.isDarwin "-E '^(CBLAS-(x[sdcz]cblat[23]))$'";
-
-  checkPhase = ''
-    runHook preCheck
-    ctest ${finalAttrs.ctestArgs}
-    runHook postCheck
-  '';
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = with lib; {
-    description = "Linear Algebra PACKage";
-    homepage = "http://www.netlib.org/lapack/";
-    maintainers = with maintainers; [ markuskowa ];
-    license = licenses.bsd3;
-    pkgConfigModules = [ "lapack" ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6cd6dc4dea5..ac630d3fc445 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38091,8 +38091,7 @@ with pkgs;
 
   lapack-ilp64 = lapack.override { isILP64 = true; };
 
-  lapack-reference = callPackage ../development/libraries/science/math/liblapack { };
-  liblapack = lapack-reference;
+  lapack-reference = liblapack;
 
   libamplsolver = callPackage ../development/libraries/science/math/libamplsolver { };
 
