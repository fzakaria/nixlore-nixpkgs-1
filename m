From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] filezilla: 3.67.0 -> 3.68.1
Date: Mon, 11 Nov 2024 13:03:41 +0000
Message-ID: <355203.patch.13daba5c275e@nixpkgs.nixlore.dev>
In-Reply-To: <355203@nixpkgs.nixlore.dev>
References: <355203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355203/commits/13daba5c275e164e0114d7bbd6863f66d6b42a69
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ftp/filezilla/default.nix            | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
index e8a1f90fbfa8..aaf4c330ef6b 100644
--- a/pkgs/applications/networking/ftp/filezilla/default.nix
+++ b/pkgs/applications/networking/ftp/filezilla/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, fetchurl
+, fetchsvn
 , autoreconfHook
 , dbus
 , gettext
@@ -20,13 +20,14 @@
 , Security
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "filezilla";
-  version = "3.67.0";
+  version = "3.68.1";
 
-  src = fetchurl {
-    url = "https://download.filezilla-project.org/client/FileZilla_${version}_src.tar.xz";
-    hash = "sha256-5drcgH25mc60ZJhPl00+9ZtWLFlUZlgFfpsgEYOtr5o=";
+  src = fetchsvn {
+    url = "https://svn.filezilla-project.org/svn/FileZilla3/trunk";
+    rev = "11205";
+    hash = "sha256-izaNfagJYUcPRPihZ1yXwLUTHunzVXuiMITW69KPSFE=";
   };
 
   configureFlags = [
