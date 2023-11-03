From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xosview: split man output
Date: Fri, 03 Nov 2023 21:19:45 +0000
Message-ID: <265313.patch.addfc43884ac@nixpkgs.nixlore.dev>
In-Reply-To: <265313@nixpkgs.nixlore.dev>
References: <265313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265313/commits/addfc43884ac49b5625715d9f88a7b9ef2cb49eb
X-GitHub-Login: AndersonTorres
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
