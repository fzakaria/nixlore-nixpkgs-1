From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] blas-reference: migrate to by-name
Date: Mon, 03 Jun 2024 01:48:13 +0000
Message-ID: <316780.patch.2f9f8fa4af9e@nixpkgs.nixlore.dev>
In-Reply-To: <316780@nixpkgs.nixlore.dev>
References: <316780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316780/commits/2f9f8fa4af9ec15346336cd59f9e383cd1f9ed22
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blas-reference/package.nix    | 44 +++++++++++++++++++
 .../libraries/science/math/blas/default.nix   | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/bl/blas-reference/package.nix
 delete mode 100644 pkgs/development/libraries/science/math/blas/default.nix

diff --git a/pkgs/by-name/bl/blas-reference/package.nix b/pkgs/by-name/bl/blas-reference/package.nix
new file mode 100644
index 000000000000..4431ab63c7b7
--- /dev/null
+++ b/pkgs/by-name/bl/blas-reference/package.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchurl, cmake, gfortran
+# Whether to build with ILP64 interface
+, blas64 ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "blas";
+  version = "3.12.0";
+
+  src = fetchurl {
+    url = "http://www.netlib.org/blas/${pname}-${version}.tgz";
+    sha256 = "sha256-zMQbXQiOUNsAMDF66bDJrzdXEME5KsrR/iCWAtpaWq0=";
+  };
+
+  passthru = { inherit blas64; };
+
+  nativeBuildInputs = [ cmake gfortran ];
+
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ]
+    ++ lib.optional blas64 "-DBUILD_INDEX64=ON";
+
+  postInstall = let
+    canonicalExtension = if stdenv.hostPlatform.isLinux
+                       then "${stdenv.hostPlatform.extensions.sharedLibrary}.${lib.versions.major version}"
+                       else stdenv.hostPlatform.extensions.sharedLibrary;
+  in lib.optionalString blas64 ''
+    ln -s $out/lib/libblas64${canonicalExtension} $out/lib/libblas${canonicalExtension}
+  '';
+
+  preFixup = lib.optionalString stdenv.isDarwin ''
+    for fn in $(find $out/lib -name "*.so*"); do
+      if [ -L "$fn" ]; then continue; fi
+      install_name_tool -id "$fn" "$fn"
+    done
+  '';
+
+  meta = with lib; {
+    description = "Basic Linear Algebra Subprograms";
+    license = licenses.publicDomain;
+    maintainers = [ maintainers.markuskowa ];
+    homepage = "http://www.netlib.org/blas/";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/science/math/blas/default.nix b/pkgs/development/libraries/science/math/blas/default.nix
deleted file mode 100644
index 4431ab63c7b7..000000000000
--- a/pkgs/development/libraries/science/math/blas/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, stdenv, fetchurl, cmake, gfortran
-# Whether to build with ILP64 interface
-, blas64 ? false
-}:
-
-stdenv.mkDerivation rec {
-  pname = "blas";
-  version = "3.12.0";
-
-  src = fetchurl {
-    url = "http://www.netlib.org/blas/${pname}-${version}.tgz";
-    sha256 = "sha256-zMQbXQiOUNsAMDF66bDJrzdXEME5KsrR/iCWAtpaWq0=";
-  };
-
-  passthru = { inherit blas64; };
-
-  nativeBuildInputs = [ cmake gfortran ];
-
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ]
-    ++ lib.optional blas64 "-DBUILD_INDEX64=ON";
-
-  postInstall = let
-    canonicalExtension = if stdenv.hostPlatform.isLinux
-                       then "${stdenv.hostPlatform.extensions.sharedLibrary}.${lib.versions.major version}"
-                       else stdenv.hostPlatform.extensions.sharedLibrary;
-  in lib.optionalString blas64 ''
-    ln -s $out/lib/libblas64${canonicalExtension} $out/lib/libblas${canonicalExtension}
-  '';
-
-  preFixup = lib.optionalString stdenv.isDarwin ''
-    for fn in $(find $out/lib -name "*.so*"); do
-      if [ -L "$fn" ]; then continue; fi
-      install_name_tool -id "$fn" "$fn"
-    done
-  '';
-
-  meta = with lib; {
-    description = "Basic Linear Algebra Subprograms";
-    license = licenses.publicDomain;
-    maintainers = [ maintainers.markuskowa ];
-    homepage = "http://www.netlib.org/blas/";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1108f1fb6001..ccdcb4a0051c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38063,8 +38063,6 @@ with pkgs;
 
   blas-ilp64 = blas.override { isILP64 = true; };
 
-  blas-reference = callPackage ../development/libraries/science/math/blas { };
-
   bonmin = callPackage ../development/libraries/science/math/bonmin { };
 
   brial = callPackage ../development/libraries/science/math/brial { };
