From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] libresample: move to `pkgs/by-name`
Date: Sat, 03 Aug 2024 17:50:41 +0000
Message-ID: <332035.patch.d7988eb8266e@nixpkgs.nixlore.dev>
In-Reply-To: <332035@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035/commits/d7988eb8266e0d3020c37bd9b7e3435075ef22c2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresample/package.nix       | 29 +++++++++++++++++++
 .../libraries/libresample/default.nix         | 29 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/li/libresample/package.nix
 delete mode 100644 pkgs/development/libraries/libresample/default.nix

diff --git a/pkgs/by-name/li/libresample/package.nix b/pkgs/by-name/li/libresample/package.nix
new file mode 100644
index 000000000000..6ca1d09ef202
--- /dev/null
+++ b/pkgs/by-name/li/libresample/package.nix
@@ -0,0 +1,29 @@
+{lib, stdenv, fetchurl, cmake}:
+
+let
+  patch = fetchurl {
+    url = "mirror://debian/pool/main/libr/libresample/libresample_0.1.3-3.diff.gz";
+    sha256 = "063w8rqxw87fc89gas47vk0ll7xl8cy7d8g70gm1l62bqkkajklx";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "libresample";
+  version = "0.1.3";
+  src = fetchurl {
+    url = "mirror://debian/pool/main/libr/libresample/libresample_${version}.orig.tar.gz";
+    sha256 = "05a8mmh1bw5afqx0kfdqzmph4x2npcs4idx0p0v6q95lwf22l8i0";
+  };
+  patches = [ patch ];
+  preConfigure = ''
+    cat debian/patches/1001_shlib-cmake.patch | patch -p1
+  '';
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Real-time library for sampling rate conversion library";
+    license = lib.licenses.lgpl2Plus;
+    homepage = "https://ccrma.stanford.edu/~jos/resample/Free_Resampling_Software.html";
+    maintainers = [ lib.maintainers.sander ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libresample/default.nix b/pkgs/development/libraries/libresample/default.nix
deleted file mode 100644
index 6ca1d09ef202..000000000000
--- a/pkgs/development/libraries/libresample/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{lib, stdenv, fetchurl, cmake}:
-
-let
-  patch = fetchurl {
-    url = "mirror://debian/pool/main/libr/libresample/libresample_0.1.3-3.diff.gz";
-    sha256 = "063w8rqxw87fc89gas47vk0ll7xl8cy7d8g70gm1l62bqkkajklx";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "libresample";
-  version = "0.1.3";
-  src = fetchurl {
-    url = "mirror://debian/pool/main/libr/libresample/libresample_${version}.orig.tar.gz";
-    sha256 = "05a8mmh1bw5afqx0kfdqzmph4x2npcs4idx0p0v6q95lwf22l8i0";
-  };
-  patches = [ patch ];
-  preConfigure = ''
-    cat debian/patches/1001_shlib-cmake.patch | patch -p1
-  '';
-  nativeBuildInputs = [ cmake ];
-
-  meta = {
-    description = "Real-time library for sampling rate conversion library";
-    license = lib.licenses.lgpl2Plus;
-    homepage = "https://ccrma.stanford.edu/~jos/resample/Free_Resampling_Software.html";
-    maintainers = [ lib.maintainers.sander ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a529941abd26..5279a511f82b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22031,8 +22031,6 @@ with pkgs;
     python = python3;
   };
 
-  libresample = callPackage ../development/libraries/libresample { };
-
   librevenge = callPackage ../development/libraries/librevenge { };
 
   librime = callPackage ../development/libraries/librime { };
