From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/6]_libgedit-gtksourceview:_299.2.1_=E2=86=92_299.3.0?=
Date: Wed, 18 Sep 2024 16:01:49 +0000
Message-ID: <342828.patch.e35907492cfa@nixpkgs.nixlore.dev>
In-Reply-To: <342828@nixpkgs.nixlore.dev>
References: <342828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342828/commits/e35907492cfa4f2630fb42c49fa28a566ee853fb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/libgedit-gtksourceview/-/compare/299.2.1...299.3.0
---
 .../li/libgedit-gtksourceview/package.nix      | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libgedit-gtksourceview/package.nix b/pkgs/by-name/li/libgedit-gtksourceview/package.nix
index 70b3fb276e95..3e6a7fc5891e 100644
--- a/pkgs/by-name/li/libgedit-gtksourceview/package.nix
+++ b/pkgs/by-name/li/libgedit-gtksourceview/package.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchFromGitHub
+, fetchFromGitLab
 , docbook-xsl-nons
 , gobject-introspection
 , gtk-doc
@@ -16,15 +16,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgedit-gtksourceview";
-  version = "299.2.1";
+  version = "299.3.0";
 
   outputs = [ "out" "dev" "devdoc" ];
 
-  src = fetchFromGitHub {
-    owner = "gedit-technology";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "gedit";
     repo = "libgedit-gtksourceview";
     rev = finalAttrs.version;
-    hash = "sha256-fmYIZvsB3opstpPEd9vahcD9yUZKPBpSIrlNDs+eCdw=";
+    hash = "sha256-C2Bq01PlALJMr7kHsSr9VaSNcktc250yGevRYQ7Ipck=";
   };
 
   patches = [
@@ -55,13 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
     shared-mime-info
   ];
 
-  passthru.updateScript = gitUpdater {
-    odd-unstable = true;
-  };
+  passthru.updateScript = gitUpdater { };
 
   meta = with lib; {
     description = "Source code editing widget for GTK";
-    homepage = "https://github.com/gedit-technology/libgedit-gtksourceview";
+    homepage = "https://gitlab.gnome.org/World/gedit/libgedit-gtksourceview";
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ bobby285271 ];
     platforms = platforms.linux;
