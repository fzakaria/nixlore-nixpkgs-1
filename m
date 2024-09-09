From: "Masrkai" <118424417+Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 9.0.5 -> 10.0.2
Date: Mon, 09 Sep 2024 04:05:58 +0000
Message-ID: <340671.patch.3d308ed78782@nixpkgs.nixlore.dev>
In-Reply-To: <340671@nixpkgs.nixlore.dev>
References: <340671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340671/commits/3d308ed787820cdf6195aaa3a89676f8f972a529
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/super-productivity/default.nix     | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
index 4883af59286a..bfe8edcd2c97 100644
--- a/pkgs/applications/office/super-productivity/default.nix
+++ b/pkgs/applications/office/super-productivity/default.nix
@@ -1,17 +1,24 @@
-{ stdenv , lib , fetchurl , appimageTools , makeWrapper , electron }:
+{ stdenv
+, lib
+, fetchurl
+, appimageTools
+, makeWrapper
+, electron
+}:
 
 stdenv.mkDerivation rec {
   pname = "super-productivity";
-  version = "9.0.5";
+  version = "10.0.2";
 
   src = fetchurl {
     url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity-${version}.AppImage";
-    sha256 = "sha256-eNAoLcQWnsTDA7sG8i0Ur9BZ+pNt4AK1GOppFCD1ZGg=";
+    hash = "sha256-TPe2wijTzlro9rtESJHPL1phtraSW5kTHfctSTTumGs=";
     name = "${pname}-${version}.AppImage";
   };
 
   appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
+    name = "${pname}-${version}";
+    inherit src;
   };
 
   dontUnpack = true;
@@ -41,11 +48,12 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "To Do List / Time Tracker with Jira Integration";
+    description = "To-do list & time tracker for programmers and other digital workers with Jira, Github, and Gitlab integration";
     homepage = "https://super-productivity.com";
+    downloadPage = "https://github.com/johannesjo/super-productivity/releases";
     license = licenses.mit;
-    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ offline ];
-    mainProgram = "super-productivity";
+    platforms = [ "x86_64-linux" ];
+    mainProgram = pname;
   };
-}
+}
\ No newline at end of file
