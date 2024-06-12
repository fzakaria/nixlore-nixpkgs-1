From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] libmatroska: migrate to by-name
Date: Wed, 12 Jun 2024 04:21:42 +0000
Message-ID: <319214.patch.065aa24d39a6@nixpkgs.nixlore.dev>
In-Reply-To: <319214@nixpkgs.nixlore.dev>
References: <319214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319214/commits/065aa24d39a6287513287dbd340479d7bc5703ec
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmatroska/package.nix       | 30 +++++++++++++++++++
 .../libraries/libmatroska/default.nix         | 30 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 30 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/li/libmatroska/package.nix
 delete mode 100644 pkgs/development/libraries/libmatroska/default.nix

diff --git a/pkgs/by-name/li/libmatroska/package.nix b/pkgs/by-name/li/libmatroska/package.nix
new file mode 100644
index 000000000000..7eb02d3ddd57
--- /dev/null
+++ b/pkgs/by-name/li/libmatroska/package.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libebml }:
+
+stdenv.mkDerivation rec {
+  pname = "libmatroska";
+  version = "1.7.1";
+
+  src = fetchFromGitHub {
+    owner  = "Matroska-Org";
+    repo   = "libmatroska";
+    rev    = "release-${version}";
+    sha256 = "sha256-hfu3Q1lIyMlWFWUM2Pu70Hie0rlQmua7Kq8kSIWnfHE=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [ libebml ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=YES"
+    "-DCMAKE_INSTALL_PREFIX="
+  ];
+
+  meta = with lib; {
+    description = "Library to parse Matroska files";
+    homepage = "https://matroska.org/";
+    license = licenses.lgpl21;
+    maintainers = [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libmatroska/default.nix b/pkgs/development/libraries/libmatroska/default.nix
deleted file mode 100644
index 7eb02d3ddd57..000000000000
--- a/pkgs/development/libraries/libmatroska/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libebml }:
-
-stdenv.mkDerivation rec {
-  pname = "libmatroska";
-  version = "1.7.1";
-
-  src = fetchFromGitHub {
-    owner  = "Matroska-Org";
-    repo   = "libmatroska";
-    rev    = "release-${version}";
-    sha256 = "sha256-hfu3Q1lIyMlWFWUM2Pu70Hie0rlQmua7Kq8kSIWnfHE=";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config ];
-
-  buildInputs = [ libebml ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=YES"
-    "-DCMAKE_INSTALL_PREFIX="
-  ];
-
-  meta = with lib; {
-    description = "Library to parse Matroska files";
-    homepage = "https://matroska.org/";
-    license = licenses.lgpl21;
-    maintainers = [ ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a87b68828c0..3f282f1a357a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22177,8 +22177,6 @@ with pkgs;
     jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
 
-  libmatroska = callPackage ../development/libraries/libmatroska { };
-
   libmd = callPackage ../development/libraries/libmd { };
 
   libmemcached = callPackage ../development/libraries/libmemcached { };
