From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sof-firmware: remove use of with lib;
Date: Thu, 24 Apr 2025 12:51:03 +0000
Message-ID: <401442.patch.f2685502facf@nixpkgs.nixlore.dev>
In-Reply-To: <401442@nixpkgs.nixlore.dev>
References: <401442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401442/commits/f2685502facf04beb2b4487186972409aa254ca8
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sof-firmware/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/sof-firmware/package.nix b/pkgs/by-name/so/sof-firmware/package.nix
index e9c483c4c1bf..344d300f52b3 100644
--- a/pkgs/by-name/so/sof-firmware/package.nix
+++ b/pkgs/by-name/so/sof-firmware/package.nix
@@ -27,20 +27,20 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/thesofproject/sof-bin/releases/tag/v${version}";
     description = "Sound Open Firmware";
     homepage = "https://www.sofproject.org/";
-    license = with licenses; [
+    license = with lib.licenses; [
       bsd3
       isc
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       lblasc
       evenbrenden
       hmenke
     ];
-    platforms = with platforms; linux;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = with lib.platforms; linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
