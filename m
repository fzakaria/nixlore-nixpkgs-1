From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libconfig: migrate to by-name
Date: Sun, 27 Oct 2024 10:22:17 +0000
Message-ID: <351618.patch.05749c700270@nixpkgs.nixlore.dev>
In-Reply-To: <351618@nixpkgs.nixlore.dev>
References: <351618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351618/commits/05749c700270e1c3c6b31a764e7b463218382891
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libconfig/package.nix         | 34 +++++++++++++++++++
 .../libraries/libconfig/default.nix           | 34 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/li/libconfig/package.nix
 delete mode 100644 pkgs/development/libraries/libconfig/default.nix

diff --git a/pkgs/by-name/li/libconfig/package.nix b/pkgs/by-name/li/libconfig/package.nix
new file mode 100644
index 000000000000..f0cc94171531
--- /dev/null
+++ b/pkgs/by-name/li/libconfig/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  # This also disables building tests.
+  # on static windows cross-compile they fail to build
+  doCheck ? with stdenv.hostPlatform; !(isWindows && isStatic),
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libconfig";
+  version = "1.7.3";
+
+  src = fetchurl {
+    url = "https://hyperrealm.github.io/${finalAttrs.pname}/dist/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-VFFm1srAN3RDgdHpzFpUBQlOe/rRakEWmbz/QLuzHuc=";
+  };
+
+  inherit doCheck;
+
+  configureFlags =
+    lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isStatic) "--disable-examples"
+    ++ lib.optional (!finalAttrs.doCheck) "--disable-tests";
+
+  cmakeFlags = lib.optionals (!finalAttrs.doCheck) [ "-DBUILD_TESTS:BOOL=OFF" ];
+
+  meta = {
+    homepage = "https://hyperrealm.github.io/libconfig/";
+    description = "C/C++ library for processing configuration files";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ stv0g ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/libconfig/default.nix b/pkgs/development/libraries/libconfig/default.nix
deleted file mode 100644
index f0cc94171531..000000000000
--- a/pkgs/development/libraries/libconfig/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  # This also disables building tests.
-  # on static windows cross-compile they fail to build
-  doCheck ? with stdenv.hostPlatform; !(isWindows && isStatic),
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libconfig";
-  version = "1.7.3";
-
-  src = fetchurl {
-    url = "https://hyperrealm.github.io/${finalAttrs.pname}/dist/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-VFFm1srAN3RDgdHpzFpUBQlOe/rRakEWmbz/QLuzHuc=";
-  };
-
-  inherit doCheck;
-
-  configureFlags =
-    lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isStatic) "--disable-examples"
-    ++ lib.optional (!finalAttrs.doCheck) "--disable-tests";
-
-  cmakeFlags = lib.optionals (!finalAttrs.doCheck) [ "-DBUILD_TESTS:BOOL=OFF" ];
-
-  meta = {
-    homepage = "https://hyperrealm.github.io/libconfig/";
-    description = "C/C++ library for processing configuration files";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ stv0g ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46bc00824633..4c6a293bb64b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9587,8 +9587,6 @@ with pkgs;
 
   libcork = callPackage ../development/libraries/libcork { };
 
-  libconfig = callPackage ../development/libraries/libconfig { };
-
   libcmis = callPackage ../development/libraries/libcmis { };
 
   libee = callPackage ../development/libraries/libee { };
