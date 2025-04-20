From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitkraken: remove scoped lib usage
Date: Sun, 20 Apr 2025 00:18:02 +0000
Message-ID: <400203.patch.1d83124971ca@nixpkgs.nixlore.dev>
In-Reply-To: <400203@nixpkgs.nixlore.dev>
References: <400203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400203/commits/1d83124971cafcdb9820bfbdd37ddd2e8537b7f0
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index a3b747682e9a..6478f127006b 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -80,13 +80,13 @@ let
 
   src = srcs.${stdenv.hostPlatform.system} or throwSystem;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.gitkraken.com/git-client";
     description = "Simplifying Git for any OS";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
+    license = lib.licenses.unfree;
     platforms = builtins.attrNames srcs;
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       nicolas-goudry
       Rishik-Y
     ];
