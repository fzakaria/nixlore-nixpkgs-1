From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] taisei: move to pkgs/by-name
Date: Mon, 04 Nov 2024 19:35:46 +0000
Message-ID: <353696.patch.5e5192e6c12a@nixpkgs.nixlore.dev>
In-Reply-To: <353696@nixpkgs.nixlore.dev>
References: <353696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353696/commits/5e5192e6c12a630e592e38b2a119933463b8b8cb
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taisei/0001-lto-fix.patch | 13 +++++++
 pkgs/by-name/ta/taisei/package.nix        | 47 +++++++++++++++++++++++
 pkgs/games/taisei/0001-lto-fix.patch      | 13 -------
 pkgs/games/taisei/default.nix             | 47 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 5 files changed, 60 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/ta/taisei/0001-lto-fix.patch
 create mode 100644 pkgs/by-name/ta/taisei/package.nix
 delete mode 100644 pkgs/games/taisei/0001-lto-fix.patch
 delete mode 100644 pkgs/games/taisei/default.nix

diff --git a/pkgs/by-name/ta/taisei/0001-lto-fix.patch b/pkgs/by-name/ta/taisei/0001-lto-fix.patch
new file mode 100644
index 000000000000..eed7b845f53c
--- /dev/null
+++ b/pkgs/by-name/ta/taisei/0001-lto-fix.patch
@@ -0,0 +1,13 @@
+diff --git a/meson.build b/meson.build
+index 80aa58d..c7e9d0a 100644
+--- a/meson.build
++++ b/meson.build
+@@ -17,7 +17,7 @@ project('taisei', 'c',
+         # You may want to change these for a debug build dir
+         'buildtype=release',
+         'strip=true',
+-        'b_lto=true',
++        'b_lto=false',
+         'b_ndebug=if-release',
+     ]
+ )
diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
new file mode 100644
index 000000000000..ee5712f7b7f6
--- /dev/null
+++ b/pkgs/by-name/ta/taisei/package.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, fetchurl
+# Build depends
+, docutils, meson, ninja, pkg-config, python3
+# Runtime depends
+, glfw, SDL2, SDL2_mixer
+, cglm, freetype, libpng, libwebp, libzip, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "taisei";
+  version = "1.3.2";
+
+  src = fetchurl {
+    url = "https://github.com/taisei-project/${pname}/releases/download/v${version}/${pname}-v${version}.tar.xz";
+    sha256 = "1g53fcyrlzmvlsb40pw90gaglysv6n1w42hk263iv61ibhdmzh6v";
+  };
+
+  nativeBuildInputs = [
+    docutils meson ninja pkg-config python3
+  ];
+
+  buildInputs = [
+    glfw SDL2 SDL2_mixer
+    cglm freetype libpng libwebp libzip zlib
+  ];
+
+  patches = [ ./0001-lto-fix.patch ];
+
+  preConfigure = ''
+    patchShebangs .
+  '';
+
+  meta = with lib; {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Free and open-source Touhou Project clone and fangame";
+    mainProgram = "taisei";
+    longDescription = ''
+      Taisei is an open clone of the Tōhō Project series. Tōhō is a one-man
+      project of shoot-em-up games set in an isolated world full of Japanese
+      folklore.
+    '';
+    homepage = "https://taisei-project.org/";
+    license = [ licenses.mit licenses.cc-by-40 ];
+    maintainers = [ maintainers.lambda-11235 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/games/taisei/0001-lto-fix.patch b/pkgs/games/taisei/0001-lto-fix.patch
deleted file mode 100644
index eed7b845f53c..000000000000
--- a/pkgs/games/taisei/0001-lto-fix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 80aa58d..c7e9d0a 100644
---- a/meson.build
-+++ b/meson.build
-@@ -17,7 +17,7 @@ project('taisei', 'c',
-         # You may want to change these for a debug build dir
-         'buildtype=release',
-         'strip=true',
--        'b_lto=true',
-+        'b_lto=false',
-         'b_ndebug=if-release',
-     ]
- )
diff --git a/pkgs/games/taisei/default.nix b/pkgs/games/taisei/default.nix
deleted file mode 100644
index ee5712f7b7f6..000000000000
--- a/pkgs/games/taisei/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib, stdenv, fetchurl
-# Build depends
-, docutils, meson, ninja, pkg-config, python3
-# Runtime depends
-, glfw, SDL2, SDL2_mixer
-, cglm, freetype, libpng, libwebp, libzip, zlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "taisei";
-  version = "1.3.2";
-
-  src = fetchurl {
-    url = "https://github.com/taisei-project/${pname}/releases/download/v${version}/${pname}-v${version}.tar.xz";
-    sha256 = "1g53fcyrlzmvlsb40pw90gaglysv6n1w42hk263iv61ibhdmzh6v";
-  };
-
-  nativeBuildInputs = [
-    docutils meson ninja pkg-config python3
-  ];
-
-  buildInputs = [
-    glfw SDL2 SDL2_mixer
-    cglm freetype libpng libwebp libzip zlib
-  ];
-
-  patches = [ ./0001-lto-fix.patch ];
-
-  preConfigure = ''
-    patchShebangs .
-  '';
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Free and open-source Touhou Project clone and fangame";
-    mainProgram = "taisei";
-    longDescription = ''
-      Taisei is an open clone of the Tōhō Project series. Tōhō is a one-man
-      project of shoot-em-up games set in an isolated world full of Japanese
-      folklore.
-    '';
-    homepage = "https://taisei-project.org/";
-    license = [ licenses.mit licenses.cc-by-40 ];
-    maintainers = [ maintainers.lambda-11235 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 062a4d288373..2a8a82cba2f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34980,8 +34980,6 @@ with pkgs;
 
   t4kcommon = callPackage ../games/t4kcommon { };
 
-  taisei = callPackage ../games/taisei { };
-
   tcl2048 = callPackage ../games/tcl2048 { };
 
   the-powder-toy = callPackage ../by-name/th/the-powder-toy/package.nix {
