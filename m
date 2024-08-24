From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] scs: move to pkgs/by-name
Date: Sat, 24 Aug 2024 14:57:11 +0000
Message-ID: <337025.patch.6c54bbc79aa7@nixpkgs.nixlore.dev>
In-Reply-To: <337025@nixpkgs.nixlore.dev>
References: <337025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337025/commits/6c54bbc79aa78b57d4ec4e531b8fbb69d6f807d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scs/package.nix               | 52 +++++++++++++++++++
 .../libraries/science/math/scs/default.nix    | 52 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/sc/scs/package.nix
 delete mode 100644 pkgs/development/libraries/science/math/scs/default.nix

diff --git a/pkgs/by-name/sc/scs/package.nix b/pkgs/by-name/sc/scs/package.nix
new file mode 100644
index 000000000000..087f4787a53b
--- /dev/null
+++ b/pkgs/by-name/sc/scs/package.nix
@@ -0,0 +1,52 @@
+{ lib, stdenv, fetchFromGitHub, blas, lapack, gfortran, fixDarwinDylibNames }:
+
+assert (!blas.isILP64) && (!lapack.isILP64);
+
+stdenv.mkDerivation rec {
+  pname = "scs";
+  version = "3.2.3";
+
+  src = fetchFromGitHub {
+    owner = "cvxgrp";
+    repo = "scs";
+    rev = version;
+    sha256 = "sha256-0g0r3DNgkPZgag0qtz79Wk3Cre1I2yaabFi3OgUzgfc=";
+  };
+
+  # Actually link and add libgfortran to the rpath
+  postPatch = ''
+    substituteInPlace scs.mk \
+      --replace "#-lgfortran" "-lgfortran" \
+      --replace "gcc" "cc"
+  '';
+
+  nativeBuildInputs = lib.optional stdenv.isDarwin fixDarwinDylibNames;
+
+  buildInputs = [ blas lapack gfortran.cc.lib ];
+
+  doCheck = true;
+
+  # Test demo requires passing data and seed; numbers chosen arbitrarily.
+  postCheck = ''
+    ./out/demo_socp_indirect 42 0.42 0.42 42
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib
+    cp -r include $out/
+    cp out/*.a out/*.so out/*.dylib $out/lib/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Splitting Conic Solver";
+    longDescription = ''
+      Numerical optimization package for solving large-scale convex cone problems
+    '';
+    homepage = "https://github.com/cvxgrp/scs";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = [ maintainers.bhipple ];
+  };
+}
diff --git a/pkgs/development/libraries/science/math/scs/default.nix b/pkgs/development/libraries/science/math/scs/default.nix
deleted file mode 100644
index 087f4787a53b..000000000000
--- a/pkgs/development/libraries/science/math/scs/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, blas, lapack, gfortran, fixDarwinDylibNames }:
-
-assert (!blas.isILP64) && (!lapack.isILP64);
-
-stdenv.mkDerivation rec {
-  pname = "scs";
-  version = "3.2.3";
-
-  src = fetchFromGitHub {
-    owner = "cvxgrp";
-    repo = "scs";
-    rev = version;
-    sha256 = "sha256-0g0r3DNgkPZgag0qtz79Wk3Cre1I2yaabFi3OgUzgfc=";
-  };
-
-  # Actually link and add libgfortran to the rpath
-  postPatch = ''
-    substituteInPlace scs.mk \
-      --replace "#-lgfortran" "-lgfortran" \
-      --replace "gcc" "cc"
-  '';
-
-  nativeBuildInputs = lib.optional stdenv.isDarwin fixDarwinDylibNames;
-
-  buildInputs = [ blas lapack gfortran.cc.lib ];
-
-  doCheck = true;
-
-  # Test demo requires passing data and seed; numbers chosen arbitrarily.
-  postCheck = ''
-    ./out/demo_socp_indirect 42 0.42 0.42 42
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/lib
-    cp -r include $out/
-    cp out/*.a out/*.so out/*.dylib $out/lib/
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Splitting Conic Solver";
-    longDescription = ''
-      Numerical optimization package for solving large-scale convex cone problems
-    '';
-    homepage = "https://github.com/cvxgrp/scs";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = [ maintainers.bhipple ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff352964cc01..3f3741a71ad7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37184,8 +37184,6 @@ with pkgs;
 
   QuadProgpp = callPackage ../development/libraries/science/math/QuadProgpp { };
 
-  scs = callPackage ../development/libraries/science/math/scs { };
-
   sage = callPackage ../applications/science/math/sage { };
   sageWithDoc = sage.override { withDoc = true; };
 
