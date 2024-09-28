From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grilo-plugins: fix cross compilation, set strictDeps
Date: Sat, 28 Sep 2024 14:28:03 +0000
Message-ID: <345112.patch.dd15cc9baa31@nixpkgs.nixlore.dev>
In-Reply-To: <345112@nixpkgs.nixlore.dev>
References: <345112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345112/commits/dd15cc9baa31d902bd281cdbe6d06b24c0e633af
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/grilo-plugins/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/grilo-plugins/default.nix b/pkgs/development/libraries/grilo-plugins/default.nix
index 128ed788f43f..aa449b86e795 100644
--- a/pkgs/development/libraries/grilo-plugins/default.nix
+++ b/pkgs/development/libraries/grilo-plugins/default.nix
@@ -6,6 +6,7 @@
 , pkg-config
 , gettext
 , gperf
+, glib
 , sqlite
 , libarchive
 , libdmapsharing
@@ -52,6 +53,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -59,6 +66,7 @@ stdenv.mkDerivation rec {
     gettext
     itstool
     gperf # for lua-factory
+    glib # glib-compile-resources
   ];
 
   buildInputs = [
