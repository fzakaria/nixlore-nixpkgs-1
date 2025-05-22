From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] tokei: remove `with lib;`
Date: Thu, 22 May 2025 21:42:53 +0000
Message-ID: <409910.patch.5d6cb0e410b2@nixpkgs.nixlore.dev>
In-Reply-To: <409910@nixpkgs.nixlore.dev>
References: <409910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409910/commits/5d6cb0e410b21605f48bdacd63976d3325b10830
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tokei/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tokei/package.nix b/pkgs/by-name/to/tokei/package.nix
index 7d0efd22480f..7021d548e472 100644
--- a/pkgs/by-name/to/tokei/package.nix
+++ b/pkgs/by-name/to/tokei/package.nix
@@ -28,17 +28,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # enable all output formats
   buildFeatures = [ "all" ];
 
-  meta = with lib; {
+  meta = {
     description = "Program that allows you to count your code, quickly";
     longDescription = ''
       Tokei is a program that displays statistics about your code. Tokei will show number of files, total lines within those files and code, comments, and blanks grouped by language.
     '';
     homepage = "https://github.com/XAMPPRocky/tokei";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20 # or
       mit
     ];
-    maintainers = with maintainers; [ ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "tokei";
   };
 })
