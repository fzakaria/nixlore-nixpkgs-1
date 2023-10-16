From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] xosview: split man output
Date: Mon, 16 Oct 2023 13:01:30 +0000
Message-ID: <261410.patch.235bc12b4f4c@nixpkgs.nixlore.dev>
In-Reply-To: <261410@nixpkgs.nixlore.dev>
References: <261410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261410/commits/235bc12b4f4c88d7c472ad5f052499bee9a00826
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xosview/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xo/xosview/package.nix b/pkgs/by-name/xo/xosview/package.nix
index 06f378cab466..e18ef0ac3cdd 100644
--- a/pkgs/by-name/xo/xosview/package.nix
+++ b/pkgs/by-name/xo/xosview/package.nix
@@ -11,11 +11,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "hills";
-    repo = finalAttrs.pname;
+    repo = "xosview";
     rev = finalAttrs.version;
     hash = "sha256-9Pr7voJiCH7oBziMFRHCWxoyuGdndcdRD2POjiNT7yw=";
   };
 
+  outputs = [ "out" "man" ];
+
   dontConfigure = true;
 
   buildInputs = [
@@ -28,13 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
     "PLATFORM=linux"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.pogo.org.uk/~mark/xosview/";
     description = "A classic system monitoring tool";
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     mainProgram = "xosview";
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = with platforms; linux;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = with lib.platforms; linux;
   };
 })
-# TODO: generalize to other platforms
+
