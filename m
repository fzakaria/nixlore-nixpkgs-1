From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/39] qodem: modernize
Date: Thu, 11 Jul 2024 23:21:03 +0000
Message-ID: <326402.patch.b78f96a5d815@nixpkgs.nixlore.dev>
In-Reply-To: <326402@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402/commits/b78f96a5d8152bfb67ce56458b0a97ad8695be58
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qodem/package.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/qo/qodem/package.nix b/pkgs/by-name/qo/qodem/package.nix
index 7cf505f91449..7b791d032ef0 100644
--- a/pkgs/by-name/qo/qodem/package.nix
+++ b/pkgs/by-name/qo/qodem/package.nix
@@ -2,29 +2,28 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoconf,
-  automake,
+  autoreconfHook,
   ncurses,
   SDL,
   gpm,
   miniupnpc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qodem";
   version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "klamonte";
     repo = "qodem";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "NAdcTVmNrDa3rbsbxJxFoI7sz5NK5Uw+TbP+a1CdB+Q=";
   };
 
   nativeBuildInputs = [
-    autoconf
-    automake
+    autoreconfHook
   ];
+
   buildInputs = [
     ncurses
     SDL
@@ -32,7 +31,13 @@ stdenv.mkDerivation rec {
     miniupnpc
   ];
 
-  meta = with lib; {
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  __structuredAttrs = true;
+
+  meta = {
     homepage = "https://qodem.sourceforge.net/";
     description = "Re-implementation of the DOS-era Qmodem serial communications package";
     longDescription = ''
@@ -42,7 +47,8 @@ stdenv.mkDerivation rec {
       terminal screen features of Qmodem over both modem and Internet
       connections.
     '';
-    maintainers = with maintainers; [ embr ];
-    license = licenses.publicDomain;
+    maintainers = with lib.maintainers; [ embr ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.publicDomain;
   };
-}
+})
