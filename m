From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] taisei: refactor
Date: Mon, 04 Nov 2024 19:35:48 +0000
Message-ID: <353696.patch.1ffa3b644df1@nixpkgs.nixlore.dev>
In-Reply-To: <353696@nixpkgs.nixlore.dev>
References: <353696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353696/commits/1ffa3b644df17a5ec4fa18bfeac36022c7e2e970
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taisei/0001-lto-fix.patch | 13 -------------
 pkgs/by-name/ta/taisei/package.nix        | 14 +++++++-------
 2 files changed, 7 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/ta/taisei/0001-lto-fix.patch

diff --git a/pkgs/by-name/ta/taisei/0001-lto-fix.patch b/pkgs/by-name/ta/taisei/0001-lto-fix.patch
deleted file mode 100644
index eed7b845f53c..000000000000
--- a/pkgs/by-name/ta/taisei/0001-lto-fix.patch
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
diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
index fc3b99db6e0a..0a48f6e4db8f 100644
--- a/pkgs/by-name/ta/taisei/package.nix
+++ b/pkgs/by-name/ta/taisei/package.nix
@@ -49,13 +49,13 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  patches = [ ./0001-lto-fix.patch ];
+  mesonFlags = [ "-Db_lto=false" ];
 
   preConfigure = ''
     patchShebangs .
   '';
 
-  meta = with lib; {
+  meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Free and open-source Touhou Project clone and fangame";
     mainProgram = "taisei";
@@ -65,11 +65,11 @@ stdenv.mkDerivation rec {
       folklore.
     '';
     homepage = "https://taisei-project.org/";
-    license = [
-      licenses.mit
-      licenses.cc-by-40
+    license = with lib.licenses; [
+      mit
+      cc-by-40
     ];
-    maintainers = [ maintainers.lambda-11235 ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ lambda-11235 ];
+    platforms = lib.platforms.all;
   };
 }
