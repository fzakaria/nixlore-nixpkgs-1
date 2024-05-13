From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] acr: migrate to by-name
Date: Mon, 13 May 2024 22:12:01 +0000
Message-ID: <311486.patch.d9b1a7342e98@nixpkgs.nixlore.dev>
In-Reply-To: <311486@nixpkgs.nixlore.dev>
References: <311486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311486/commits/d9b1a7342e987c3d1c6c60b9a59942869518a109
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acr/package.nix             | 33 +++++++++++++++++++++
 pkgs/development/tools/misc/acr/default.nix | 33 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/ac/acr/package.nix
 delete mode 100644 pkgs/development/tools/misc/acr/default.nix

diff --git a/pkgs/by-name/ac/acr/package.nix b/pkgs/by-name/ac/acr/package.nix
new file mode 100644
index 000000000000..cfe15ac52150
--- /dev/null
+++ b/pkgs/by-name/ac/acr/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "acr";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "radareorg";
+    repo = "acr";
+    rev = finalAttrs.version;
+    hash = "sha256-JReYgIqQISQuLPd4pUbqbKtBOXT0/YJCn9czz2VTVBs=";
+  };
+
+  preConfigure = ''
+    chmod +x ./autogen.sh && ./autogen.sh
+  '';
+
+  meta = {
+    homepage = "https://github.com/radareorg/acr/";
+    description = "Pure shell autoconf replacement";
+    longDescription = ''
+      ACR tries to replace autoconf functionality generating a full-compatible
+      'configure' script (runtime flags). But using shell-script instead of
+      m4. This means that ACR is faster, smaller and easy to use.
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/tools/misc/acr/default.nix b/pkgs/development/tools/misc/acr/default.nix
deleted file mode 100644
index 2ddc23f51c3c..000000000000
--- a/pkgs/development/tools/misc/acr/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "acr";
-  version = "2.1.2";
-
-  src = fetchFromGitHub {
-    owner = "radareorg";
-    repo = "acr";
-    rev = finalAttrs.version;
-    hash = "sha256-xKB9zBw9sX+z/yBzvfIzQPyOHzlCAGfGLyuLGRoyWbg=";
-  };
-
-  preConfigure = ''
-    chmod +x ./autogen.sh && ./autogen.sh
-  '';
-
-  meta = {
-    homepage = "https://github.com/radareorg/acr/";
-    description = "Pure shell autoconf replacement";
-    longDescription = ''
-      ACR tries to replace autoconf functionality generating a full-compatible
-      'configure' script (runtime flags). But using shell-script instead of
-      m4. This means that ACR is faster, smaller and easy to use.
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 160b65391fea..64445583c3c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18031,8 +18031,6 @@ with pkgs;
   autoconf269 = callPackage ../development/tools/misc/autoconf/2.69.nix { };
   autoconf271 = callPackage ../development/tools/misc/autoconf/2.71.nix { };
 
-  acr  = callPackage ../development/tools/misc/acr { };
-
   autocutsel = callPackage ../tools/X11/autocutsel{ };
 
   automake = automake116x;
