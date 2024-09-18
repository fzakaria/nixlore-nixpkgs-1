From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/6]_libgedit-amtk:_5.8.0_=E2=86=92_5.9.0?=
Date: Wed, 18 Sep 2024 16:01:47 +0000
Message-ID: <342828.patch.bbf75a3c3e4f@nixpkgs.nixlore.dev>
In-Reply-To: <342828@nixpkgs.nixlore.dev>
References: <342828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342828/commits/bbf75a3c3e4fd7453ab14166eb631f9fbb345866
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/libgedit-amtk/-/compare/5.8.0...5.9.0
---
 pkgs/by-name/li/libgedit-amtk/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libgedit-amtk/package.nix b/pkgs/by-name/li/libgedit-amtk/package.nix
index 4de7207660c9..76b5bfd5fcae 100644
--- a/pkgs/by-name/li/libgedit-amtk/package.nix
+++ b/pkgs/by-name/li/libgedit-amtk/package.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchFromGitHub
+, fetchFromGitLab
 , glib
 , gtk3
 , meson
@@ -17,15 +17,17 @@
 
 stdenv.mkDerivation rec {
   pname = "libgedit-amtk";
-  version = "5.8.0";
+  version = "5.9.0";
 
   outputs = [ "out" "dev" "devdoc" ];
 
-  src = fetchFromGitHub {
-    owner = "gedit-technology";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "gedit";
     repo = "libgedit-amtk";
     rev = version;
-    hash = "sha256-U77/KMZw9k9ukebCXVXAsCa4uJaTgw9irfZ/l0303kk=";
+    hash = "sha256-D6jZmadUHDtxedw/tCsKHzcWXobs6Vb7dyhbVKqu2Zc=";
   };
 
   strictDeps = true;
@@ -62,12 +64,10 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
-  passthru.updateScript = gitUpdater {
-    odd-unstable = true;
-  };
+  passthru.updateScript = gitUpdater { };
 
   meta = with lib; {
-    homepage = "https://github.com/gedit-technology/libgedit-amtk";
+    homepage = "https://gitlab.gnome.org/World/gedit/libgedit-amtk";
     description = "Actions, Menus and Toolbars Kit for GTK applications";
     maintainers = with maintainers; [ manveru bobby285271 ];
     license = licenses.lgpl21Plus;
