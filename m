From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/40] Xaw3d: rename to xaw3d
Date: Wed, 12 Jun 2024 04:43:08 +0000
Message-ID: <319219.patch.7b654ce1a55d@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/7b654ce1a55dc649168a6da0a6f7d022810e010b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xaw3d/package.nix            | 35 ++++++++++++++++++++
 pkgs/development/libraries/Xaw3d/default.nix | 35 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  2 --
 4 files changed, 36 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/xa/xaw3d/package.nix
 delete mode 100644 pkgs/development/libraries/Xaw3d/default.nix

diff --git a/pkgs/by-name/xa/xaw3d/package.nix b/pkgs/by-name/xa/xaw3d/package.nix
new file mode 100644
index 000000000000..392c11186555
--- /dev/null
+++ b/pkgs/by-name/xa/xaw3d/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchurl
+, imake
+, gccmakedep
+, bison
+, flex
+, pkg-config
+, libXext
+, libXmu
+, libXpm
+, libXp
+, libXt
+, xorgproto
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xaw3d";
+  version = "1.6.6";
+
+  src = fetchurl {
+    url = "https://www.x.org/releases/individual/lib/libXaw3d-${version}.tar.xz";
+    sha256 = "sha256-pBw+NxNa1hax8ou95wACr788tZow3zQUH4KdMurchkY=";
+  };
+  dontUseImakeConfigure = true;
+  nativeBuildInputs = [ pkg-config bison flex imake gccmakedep ];
+  buildInputs = [ libXext libXpm libXp ];
+  propagatedBuildInputs = [ libXmu libXt xorgproto ];
+
+  meta = with lib; {
+    description = "3D widget set based on the Athena Widget set";
+    platforms = lib.platforms.unix;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/libraries/Xaw3d/default.nix b/pkgs/development/libraries/Xaw3d/default.nix
deleted file mode 100644
index 83237060312f..000000000000
--- a/pkgs/development/libraries/Xaw3d/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, imake
-, gccmakedep
-, bison
-, flex
-, pkg-config
-, libXext
-, libXmu
-, libXpm
-, libXp
-, libXt
-, xorgproto
-}:
-
-stdenv.mkDerivation rec {
-  pname = "Xaw3d";
-  version = "1.6.6";
-
-  src = fetchurl {
-    url = "https://www.x.org/releases/individual/lib/libXaw3d-${version}.tar.xz";
-    sha256 = "sha256-pBw+NxNa1hax8ou95wACr788tZow3zQUH4KdMurchkY=";
-  };
-  dontUseImakeConfigure = true;
-  nativeBuildInputs = [ pkg-config bison flex imake gccmakedep ];
-  buildInputs = [ libXext libXpm libXp ];
-  propagatedBuildInputs = [ libXmu libXt xorgproto ];
-
-  meta = with lib; {
-    description = "3D widget set based on the Athena Widget set";
-    platforms = lib.platforms.unix;
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1cde5f9319ac..0f98c062858c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1413,6 +1413,7 @@ mapAliases ({
 
   ### X ###
 
+  Xaw3d = xaw3d; # Added 2024-06-12
   xbmc-retroarch-advanced-launchers = kodi-retroarch-advanced-launchers; # Added 2021-11-19
   xcbuild6Hook = throw "'xcbuild6Hook has been renamed to/replaced by 'xcbuildHook'"; # Added 2023-12-10
   xcodebuild6 = throw "'xcodebuild6' has been renamed to/replaced by 'xcodebuild'"; # Added 2023-12-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d59f581bc5cc..ba0f0c13b0c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24894,8 +24894,6 @@ with pkgs;
 
   xavs = callPackage ../development/libraries/xavs { };
 
-  Xaw3d = callPackage ../development/libraries/Xaw3d { };
-
   xbase = callPackage ../development/libraries/xbase { };
 
   xcb-util-cursor = xorg.xcbutilcursor;
