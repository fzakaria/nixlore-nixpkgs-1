From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] cataract: move to by-name
Date: Thu, 21 Nov 2024 07:28:19 +0000
Message-ID: <357786.patch.8140ccdb88a1@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/8140ccdb88a18c27c007c1b0b9167f8e15c09b52
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cataract/build.nix    | 49 --------------------
 pkgs/applications/misc/cataract/default.nix  |  8 ----
 pkgs/applications/misc/cataract/unstable.nix |  8 ----
 pkgs/by-name/ca/cataract/build.nix           | 49 ++++++++++++++++++++
 pkgs/by-name/ca/cataract/package.nix         |  8 ++++
 pkgs/by-name/ca/cataract/unstable.nix        |  8 ++++
 pkgs/top-level/all-packages.nix              |  1 -
 7 files changed, 65 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/misc/cataract/build.nix
 delete mode 100644 pkgs/applications/misc/cataract/default.nix
 delete mode 100644 pkgs/applications/misc/cataract/unstable.nix
 create mode 100644 pkgs/by-name/ca/cataract/build.nix
 create mode 100644 pkgs/by-name/ca/cataract/package.nix
 create mode 100644 pkgs/by-name/ca/cataract/unstable.nix

diff --git a/pkgs/applications/misc/cataract/build.nix b/pkgs/applications/misc/cataract/build.nix
deleted file mode 100644
index 860a49b5ce03..000000000000
--- a/pkgs/applications/misc/cataract/build.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, stdenv
-, fetchgit
-, autoreconfHook
-, glib
-, pkg-config
-, libxml2
-, exiv2
-, imagemagick6
-, version
-, sha256
-, rev }:
-
-stdenv.mkDerivation {
-  inherit version;
-  pname = "cataract";
-
-  src = fetchgit {
-    url = "git://git.bzatek.net/cataract";
-    inherit sha256 rev;
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ glib libxml2 exiv2 imagemagick6 ];
-
-  prePatch = ''
-    sed -i 's|#include <exiv2/exif.hpp>|#include <exiv2/exiv2.hpp>|' src/jpeg-utils.cpp
-  '';
-
-  # Add workaround for -fno-common toolchains like upstream gcc-10 to
-  # avoid build failures like:
-  #   ld: stats.o:/build/cataract-675e647/src/stats.h:24: multiple definition of
-  #     `stats_images'; cgg.o:/build/cataract-675e647/src/stats.h:24: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  installPhase = ''
-    mkdir $out/{bin,share} -p
-    cp src/cgg{,-dirgen} $out/bin/
-  '';
-
-  meta = with lib; {
-    homepage = "http://cgg.bzatek.net/";
-    description = "Simple static web photo gallery, designed to be clean and easily usable";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.matthiasbeyer ];
-    platforms = with platforms; linux ++ darwin;
-  };
-}
-
-
diff --git a/pkgs/applications/misc/cataract/default.nix b/pkgs/applications/misc/cataract/default.nix
deleted file mode 100644
index 3a9f20289227..000000000000
--- a/pkgs/applications/misc/cataract/default.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage }:
-
-callPackage ./build.nix {
-  version = "1.1.0";
-  rev = "675e647dc8ae918d29f520a29be9201ae85a94dd";
-  sha256 = "13b9rvcy9k2ay8w36j28kc7f4lnxp4jc0494ck3xsmwgqsawmzdj";
-}
-
diff --git a/pkgs/applications/misc/cataract/unstable.nix b/pkgs/applications/misc/cataract/unstable.nix
deleted file mode 100644
index 397aed355a95..000000000000
--- a/pkgs/applications/misc/cataract/unstable.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage }:
-
-callPackage ./build.nix {
-  version = "unstable-2016-10-18";
-  rev = "db3d992febbe703931840e9bdad95c43081694a5";
-  sha256 = "04f85piy675lq36w1mw6mw66n8911mmn4ifj8h9x47z8z806h3rf";
-}
-
diff --git a/pkgs/by-name/ca/cataract/build.nix b/pkgs/by-name/ca/cataract/build.nix
new file mode 100644
index 000000000000..860a49b5ce03
--- /dev/null
+++ b/pkgs/by-name/ca/cataract/build.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv
+, fetchgit
+, autoreconfHook
+, glib
+, pkg-config
+, libxml2
+, exiv2
+, imagemagick6
+, version
+, sha256
+, rev }:
+
+stdenv.mkDerivation {
+  inherit version;
+  pname = "cataract";
+
+  src = fetchgit {
+    url = "git://git.bzatek.net/cataract";
+    inherit sha256 rev;
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ glib libxml2 exiv2 imagemagick6 ];
+
+  prePatch = ''
+    sed -i 's|#include <exiv2/exif.hpp>|#include <exiv2/exiv2.hpp>|' src/jpeg-utils.cpp
+  '';
+
+  # Add workaround for -fno-common toolchains like upstream gcc-10 to
+  # avoid build failures like:
+  #   ld: stats.o:/build/cataract-675e647/src/stats.h:24: multiple definition of
+  #     `stats_images'; cgg.o:/build/cataract-675e647/src/stats.h:24: first defined here
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
+
+  installPhase = ''
+    mkdir $out/{bin,share} -p
+    cp src/cgg{,-dirgen} $out/bin/
+  '';
+
+  meta = with lib; {
+    homepage = "http://cgg.bzatek.net/";
+    description = "Simple static web photo gallery, designed to be clean and easily usable";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.matthiasbeyer ];
+    platforms = with platforms; linux ++ darwin;
+  };
+}
+
+
diff --git a/pkgs/by-name/ca/cataract/package.nix b/pkgs/by-name/ca/cataract/package.nix
new file mode 100644
index 000000000000..3a9f20289227
--- /dev/null
+++ b/pkgs/by-name/ca/cataract/package.nix
@@ -0,0 +1,8 @@
+{ callPackage }:
+
+callPackage ./build.nix {
+  version = "1.1.0";
+  rev = "675e647dc8ae918d29f520a29be9201ae85a94dd";
+  sha256 = "13b9rvcy9k2ay8w36j28kc7f4lnxp4jc0494ck3xsmwgqsawmzdj";
+}
+
diff --git a/pkgs/by-name/ca/cataract/unstable.nix b/pkgs/by-name/ca/cataract/unstable.nix
new file mode 100644
index 000000000000..397aed355a95
--- /dev/null
+++ b/pkgs/by-name/ca/cataract/unstable.nix
@@ -0,0 +1,8 @@
+{ callPackage }:
+
+callPackage ./build.nix {
+  version = "unstable-2016-10-18";
+  rev = "db3d992febbe703931840e9bdad95c43081694a5";
+  sha256 = "04f85piy675lq36w1mw6mw66n8911mmn4ifj8h9x47z8z806h3rf";
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3eb77751f4fe..28f2ef9f8ace 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2145,7 +2145,6 @@ with pkgs;
     sphinx = buildPackages.python3Packages.sphinx;
   };
 
-  cataract          = callPackage ../applications/misc/cataract { };
   cataract-unstable = callPackage ../applications/misc/cataract/unstable.nix { };
 
   catch2 = callPackage ../development/libraries/catch2 { };
