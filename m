From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] moe: migrate to by-name
Date: Wed, 24 Jan 2024 14:58:42 +0000
Message-ID: <283519.patch.e1fda1ae4261@nixpkgs.nixlore.dev>
In-Reply-To: <283519@nixpkgs.nixlore.dev>
References: <283519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283519/commits/e1fda1ae4261365d2f49f552b5aac816ca146027
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/moe/default.nix | 49 -----------------------
 pkgs/by-name/mo/moe/package.nix           | 49 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/editors/moe/default.nix
 create mode 100644 pkgs/by-name/mo/moe/package.nix

diff --git a/pkgs/applications/editors/moe/default.nix b/pkgs/applications/editors/moe/default.nix
deleted file mode 100644
index 9d0724f1997b..000000000000
--- a/pkgs/applications/editors/moe/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, lzip
-, ncurses
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "moe";
-  version = "1.13";
-
-  src = fetchurl {
-    url = "mirror://gnu/moe/moe-${finalAttrs.version}.tar.lz";
-    hash = "sha256-Q6VXvFEvidbHGOX0ECnP46BVaCYg642+zmMC80omFGs=";
-  };
-
-  prePatch = ''
-    substituteInPlace window_vector.cc --replace \
-      "insert( 0U, 1," \
-      "insert( 0U, 1U,"
-  '';
-
-  nativeBuildInputs = [
-    lzip
-  ];
-
-  buildInputs = [
-    ncurses
-  ];
-
-  meta = {
-    homepage = "https://www.gnu.org/software/moe/";
-    description = "A small, 8-bit clean editor";
-    longDescription = ''
-      GNU moe is a powerful, 8-bit clean, console text editor for ISO-8859 and
-      ASCII character encodings. It has a modeless, user-friendly interface,
-      online help, multiple windows, unlimited undo/redo capability, unlimited
-      line length, unlimited buffers, global search/replace (on all buffers at
-      once), block operations, automatic indentation, word wrapping, file name
-      completion, directory browser, duplicate removal from prompt histories,
-      delimiter matching, text conversion from/to UTF-8, romanization, etc.
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-    mainProgram = "moe";
-  };
-})
-# TODO: a configurable, global moerc file
diff --git a/pkgs/by-name/mo/moe/package.nix b/pkgs/by-name/mo/moe/package.nix
new file mode 100644
index 000000000000..9d0724f1997b
--- /dev/null
+++ b/pkgs/by-name/mo/moe/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchurl
+, lzip
+, ncurses
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "moe";
+  version = "1.13";
+
+  src = fetchurl {
+    url = "mirror://gnu/moe/moe-${finalAttrs.version}.tar.lz";
+    hash = "sha256-Q6VXvFEvidbHGOX0ECnP46BVaCYg642+zmMC80omFGs=";
+  };
+
+  prePatch = ''
+    substituteInPlace window_vector.cc --replace \
+      "insert( 0U, 1," \
+      "insert( 0U, 1U,"
+  '';
+
+  nativeBuildInputs = [
+    lzip
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  meta = {
+    homepage = "https://www.gnu.org/software/moe/";
+    description = "A small, 8-bit clean editor";
+    longDescription = ''
+      GNU moe is a powerful, 8-bit clean, console text editor for ISO-8859 and
+      ASCII character encodings. It has a modeless, user-friendly interface,
+      online help, multiple windows, unlimited undo/redo capability, unlimited
+      line length, unlimited buffers, global search/replace (on all buffers at
+      once), block operations, automatic indentation, word wrapping, file name
+      completion, directory browser, duplicate removal from prompt histories,
+      delimiter matching, text conversion from/to UTF-8, romanization, etc.
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+    mainProgram = "moe";
+  };
+})
+# TODO: a configurable, global moerc file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70421bfffb60..dec7eec4c38a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32128,8 +32128,6 @@ with pkgs;
 
   mi2ly = callPackage ../applications/audio/mi2ly { };
 
-  moe =  callPackage ../applications/editors/moe { };
-
   molsketch = libsForQt5.callPackage ../applications/editors/molsketch { };
 
   multiviewer-for-f1 = callPackage ../applications/video/multiviewer-for-f1 { };
