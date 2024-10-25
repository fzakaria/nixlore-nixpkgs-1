From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libpeas2: generate vala api
Date: Fri, 25 Oct 2024 01:15:01 +0000
Message-ID: <351059.patch.e95279af5351@nixpkgs.nixlore.dev>
In-Reply-To: <351059@nixpkgs.nixlore.dev>
References: <351059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351059/commits/e95279af5351e08eb0fa74131dd1f1cc3031999e
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/valent/default.nix  | 2 +-
 pkgs/development/libraries/libpeas/2.x.nix | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/valent/default.nix b/pkgs/applications/misc/valent/default.nix
index 224e105e51e7..a566cff08bdd 100644
--- a/pkgs/applications/misc/valent/default.nix
+++ b/pkgs/applications/misc/valent/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dplugin_bluez=true"
     # FIXME: libpeas2 (and libpeas) not compiled with -Dvapi=true
-    "-Dvapi=false"
+#    "-Dvapi=false"
   ];
 
   meta = {
diff --git a/pkgs/development/libraries/libpeas/2.x.nix b/pkgs/development/libraries/libpeas/2.x.nix
index f223231eaf0b..2fe5e94725d7 100644
--- a/pkgs/development/libraries/libpeas/2.x.nix
+++ b/pkgs/development/libraries/libpeas/2.x.nix
@@ -10,6 +10,7 @@
 , gjs
 , glib
 , lua5_1
+, vala
 , python3
 , spidermonkey_115
 , gnome
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    vala
   ];
 
   buildInputs = [
@@ -65,6 +67,7 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dgtk_doc=true"
+    "-Dvapi=true"
   ];
 
   postPatch = ''
