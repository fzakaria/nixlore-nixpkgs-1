From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] edgetx: remove with lib
Date: Mon, 14 Apr 2025 23:52:51 +0000
Message-ID: <398715.patch.f273becb9966@nixpkgs.nixlore.dev>
In-Reply-To: <398715@nixpkgs.nixlore.dev>
References: <398715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398715/commits/f273becb99669f43b2f841acf037efc93853bf1b
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edgetx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index be347cdae9fe..8083589d3f06 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -158,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  meta = with lib; {
+  meta = {
     description = "EdgeTX Companion transmitter support software";
     longDescription = ''
       EdgeTX Companion is used for many different tasks like loading EdgeTX
@@ -167,13 +167,13 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     mainProgram = "companion" + lib.concatStrings (lib.take 2 (lib.splitVersion finalAttrs.version));
     homepage = "https://edgetx.org/";
-    license = licenses.gpl2Only;
+    license = lib.licenses.gpl2Only;
     platforms = [
       "i686-linux"
       "x86_64-linux"
       "aarch64-linux"
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       elitak
       lopsided98
       wucke13
