From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcpr: 1.10.5 -> 1.11.0
Date: Thu, 17 Oct 2024 10:32:00 +0000
Message-ID: <349254.patch.7e60fd0f8370@nixpkgs.nixlore.dev>
In-Reply-To: <349254@nixpkgs.nixlore.dev>
References: <349254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349254/commits/7e60fd0f83700e8d8f9bd778d57ea49709205ecf
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also introduce `libcpr_1_10_5` for use by influxdb-cxx, which is
incompatible with the new version. The 1.10.5 is to be removed when
influxdb-cxx is updated.

Finally migrate package to `by-name`.
---
 pkgs/by-name/in/influxdb-cxx/package.nix      |  4 +-
 pkgs/by-name/li/libcpr/package.nix            | 56 +++++++++++++++++++
 pkgs/by-name/li/libcpr_1_10_5/package.nix     | 52 +++++++++++++++++
 pkgs/development/libraries/libcpr/default.nix | 43 --------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 110 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/li/libcpr/package.nix
 create mode 100644 pkgs/by-name/li/libcpr_1_10_5/package.nix
 delete mode 100644 pkgs/development/libraries/libcpr/default.nix

diff --git a/pkgs/by-name/in/influxdb-cxx/package.nix b/pkgs/by-name/in/influxdb-cxx/package.nix
index a5fb9cef6777..1869990db5e6 100644
--- a/pkgs/by-name/in/influxdb-cxx/package.nix
+++ b/pkgs/by-name/in/influxdb-cxx/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, boost, catch2_3, libcpr, trompeloeil }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, boost, catch2_3, libcpr_1_10_5, trompeloeil }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "influxdb-cxx";
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ boost libcpr ]
+  buildInputs = [ boost libcpr_1_10_5 ]
     ++ lib.optionals finalAttrs.finalPackage.doCheck [ catch2_3 trompeloeil ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/li/libcpr/package.nix b/pkgs/by-name/li/libcpr/package.nix
new file mode 100644
index 000000000000..abbf0dcb6e6e
--- /dev/null
+++ b/pkgs/by-name/li/libcpr/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  staticOnly ? stdenv.hostPlatform.isStatic,
+}:
+
+let
+  version = "1.11.0";
+in
+stdenv.mkDerivation {
+  pname = "libcpr";
+  inherit version;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "libcpr";
+    repo = "cpr";
+    rev = version;
+    hash = "sha256-jWyss0krj8MVFqU1LAig+4UbXO5pdcWIT+hCs9DxemM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  propagatedBuildInputs = [ curl ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=${if staticOnly then "OFF" else "ON"}"
+    "-DCPR_USE_SYSTEM_CURL=ON"
+  ];
+
+  postPatch = ''
+    # Linking with stdc++fs is no longer necessary.
+    sed -i '/stdc++fs/d' include/CMakeLists.txt
+  '';
+
+  postInstall = ''
+    substituteInPlace "$out/lib/cmake/cpr/cprTargets.cmake" \
+      --replace "_IMPORT_PREFIX \"$out\"" \
+                "_IMPORT_PREFIX \"$dev\""
+  '';
+
+  meta = with lib; {
+    description = "C++ wrapper around libcurl";
+    homepage = "https://docs.libcpr.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rycee ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/li/libcpr_1_10_5/package.nix b/pkgs/by-name/li/libcpr_1_10_5/package.nix
new file mode 100644
index 000000000000..2164dcce331a
--- /dev/null
+++ b/pkgs/by-name/li/libcpr_1_10_5/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+}:
+
+let
+  version = "1.10.5";
+in
+stdenv.mkDerivation {
+  pname = "libcpr";
+  inherit version;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "libcpr";
+    repo = "cpr";
+    rev = version;
+    hash = "sha256-mAuU2uF8d+aHvCmotgIrBi/pUp1jkP6G0f98M76zjOw=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  propagatedBuildInputs = [ curl ];
+
+  cmakeFlags = [ "-DCPR_USE_SYSTEM_CURL=ON" ];
+
+  postPatch = ''
+    # Linking with stdc++fs is no longer necessary.
+    sed -i '/stdc++fs/d' include/CMakeLists.txt
+  '';
+
+  postInstall = ''
+    substituteInPlace "$out/lib/cmake/cpr/cprTargets.cmake" \
+      --replace "_IMPORT_PREFIX \"$out\"" \
+                "_IMPORT_PREFIX \"$dev\""
+  '';
+
+  meta = with lib; {
+    description = "C++ wrapper around libcurl";
+    homepage = "https://docs.libcpr.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rycee ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/libcpr/default.nix b/pkgs/development/libraries/libcpr/default.nix
deleted file mode 100644
index 8a4025cf7097..000000000000
--- a/pkgs/development/libraries/libcpr/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, curl }:
-
-let version = "1.10.5"; in
-stdenv.mkDerivation {
-  pname = "libcpr";
-  inherit version;
-
-  outputs = [ "out" "dev" ];
-
-  src = fetchFromGitHub {
-    owner = "libcpr";
-    repo = "cpr";
-    rev = version;
-    hash = "sha256-mAuU2uF8d+aHvCmotgIrBi/pUp1jkP6G0f98M76zjOw=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  propagatedBuildInputs = [ curl ];
-
-  cmakeFlags = [
-    "-DCPR_USE_SYSTEM_CURL=ON"
-  ];
-
-  postPatch = ''
-    # Linking with stdc++fs is no longer necessary.
-    sed -i '/stdc++fs/d' include/CMakeLists.txt
-  '';
-
-  postInstall = ''
-    substituteInPlace "$out/lib/cmake/cpr/cprTargets.cmake" \
-      --replace "_IMPORT_PREFIX \"$out\"" \
-                "_IMPORT_PREFIX \"$dev\""
-  '';
-
-  meta = with lib; {
-    description = "C++ wrapper around libcurl";
-    homepage = "https://docs.libcpr.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rycee ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5e6adaedd9d..7c2a005e1521 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20667,8 +20667,6 @@ with pkgs;
 
   libcomps = callPackage ../tools/package-management/libcomps { python = python3; };
 
-  libcpr = callPackage ../development/libraries/libcpr { };
-
   libcredis = callPackage ../development/libraries/libcredis { };
 
   libctb = callPackage ../development/libraries/libctb { };
