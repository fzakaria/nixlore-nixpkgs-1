From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] undmg: refactor meta
Date: Fri, 02 Aug 2024 18:01:31 +0000
Message-ID: <331826.patch.d7bf713fbe2e@nixpkgs.nixlore.dev>
In-Reply-To: <331826@nixpkgs.nixlore.dev>
References: <331826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331826/commits/d7bf713fbe2eaabf8494c5717ae2acb2bf1e43f8
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/undmg/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/archivers/undmg/default.nix b/pkgs/tools/archivers/undmg/default.nix
index 9c28024b56e6..4d6127826a0f 100644
--- a/pkgs/tools/archivers/undmg/default.nix
+++ b/pkgs/tools/archivers/undmg/default.nix
@@ -31,15 +31,15 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
-    homepage = "https://github.com/matthewbauer/undmg";
+  meta = {
     description = "Extract a DMG file";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
+    homepage = "https://github.com/matthewbauer/undmg";
+    license = lib.licenses.gpl3;
+    mainProgram = "undmg";
+    maintainers = with lib.maintainers; [
       matthewbauer
       lnl7
     ];
-    mainProgram = "undmg";
+    platforms = lib.platforms.all;
   };
 }
