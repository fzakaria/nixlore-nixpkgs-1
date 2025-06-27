From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exploitdb: cleanup
Date: Fri, 27 Jun 2025 08:56:28 +0000
Message-ID: <420472.patch.c28e22852fae@nixpkgs.nixlore.dev>
In-Reply-To: <420472@nixpkgs.nixlore.dev>
References: <420472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420472/commits/c28e22852faed039e14d4734f7e39b6bf6cc2fd7
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rev -> tag
- use finalAttrs instead of rec
- remove `with lib;`
---
 pkgs/by-name/ex/exploitdb/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 768b8494c505..5e78747dcc88 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -5,14 +5,14 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
   version = "2025-06-27";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
-    rev = "refs/tags/${version}";
+    tag = finalAttrs.version;
     hash = "sha256-Gm3SRdt6a3hSe64iP7j+5HQ5bGZ6s3eKvxFlCkQWZHo=";
   };
 
@@ -26,19 +26,19 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Archive of public exploits and corresponding vulnerable software";
     homepage = "https://gitlab.com/exploit-database/exploitdb";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl2Plus
       gpl3Plus
       mit
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       applePrincess
       fab
     ];
     mainProgram = "searchsploit";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
