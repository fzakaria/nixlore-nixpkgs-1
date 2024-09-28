From: "Keto" <therealketo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] archivemount: Migrate to `by-name`
Date: Sat, 28 Sep 2024 02:28:32 +0000
Message-ID: <344990.patch.256d33ba46d1@nixpkgs.nixlore.dev>
In-Reply-To: <344990@nixpkgs.nixlore.dev>
References: <344990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344990/commits/256d33ba46d12c16deb55eca6b989be69138ce45
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archivemount/package.nix      | 31 +++++++++++++++++++
 .../filesystems/archivemount/default.nix      | 21 -------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 31 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/ar/archivemount/package.nix
 delete mode 100644 pkgs/tools/filesystems/archivemount/default.nix

diff --git a/pkgs/by-name/ar/archivemount/package.nix b/pkgs/by-name/ar/archivemount/package.nix
new file mode 100644
index 000000000000..026dddc46c24
--- /dev/null
+++ b/pkgs/by-name/ar/archivemount/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  fuse,
+  libarchive,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "archivemount";
+  version = "0.9.1";
+
+  src = fetchurl {
+    url = "https://www.cybernoia.de/software/archivemount/archivemount-${version}.tar.gz";
+    sha256 = "1cy5b6qril9c3ry6fv7ir87s8iyy5vxxmbyx90dm86fbra0vjaf5";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    fuse
+    libarchive
+  ];
+
+  meta = {
+    description = "Gateway between FUSE and libarchive: allows mounting of cpio, .tar.gz, .tar.bz2 archives";
+    mainProgram = "archivemount";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/filesystems/archivemount/default.nix b/pkgs/tools/filesystems/archivemount/default.nix
deleted file mode 100644
index 48e78fe7d108..000000000000
--- a/pkgs/tools/filesystems/archivemount/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, fuse, libarchive }:
-
-stdenv.mkDerivation rec {
-  pname = "archivemount";
-  version = "0.9.1";
-
-  src = fetchurl {
-    url = "https://www.cybernoia.de/software/archivemount/archivemount-${version}.tar.gz";
-    sha256 = "1cy5b6qril9c3ry6fv7ir87s8iyy5vxxmbyx90dm86fbra0vjaf5";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ fuse libarchive ];
-
-  meta = {
-    description = "Gateway between FUSE and libarchive: allows mounting of cpio, .tar.gz, .tar.bz2 archives";
-    mainProgram = "archivemount";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05c5985bd5c9..0d2eacc496a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3062,8 +3062,6 @@ with pkgs;
 
   archivebox = callPackage ../applications/misc/archivebox { };
 
-  archivemount = callPackage ../tools/filesystems/archivemount { };
-
   archivy = callPackage ../applications/misc/archivy { };
 
   arandr = callPackage ../tools/X11/arandr { };
