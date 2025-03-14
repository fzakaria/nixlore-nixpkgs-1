From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zitadel: Remove `with lib`
Date: Fri, 14 Mar 2025 05:53:07 +0000
Message-ID: <389737.patch.2fd0231e651e@nixpkgs.nixlore.dev>
In-Reply-To: <389737@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737/commits/2fd0231e651e5de70988cb2d6e30991b1b77c4a4
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per https://redirect.github.com/NixOS/nixpkgs/issues/371862

Personally I like the `builtins.attrValues { inherit (lib.maintainers) maintainer1 maintainer 2; }` trick to avoid `with` for lists too, YMMV of course.

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/zi/zitadel/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index cd19132fd3b0..13c962edb20c 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -192,13 +192,17 @@ buildGoModule rec {
     updateScript = ./update.py;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Identity and access management platform";
     homepage = "https://zitadel.com/";
     downloadPage = "https://github.com/zitadel/zitadel/releases";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = licenses.asl20;
-    sourceProvenance = [ sourceTypes.fromSource ];
-    maintainers = [ maintainers.nrabulinski ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.asl20;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    maintainers = builtins.attrValues {
+      inherit (lib.maintainers)
+        nrabulinski
+        ;
+    };
   };
 }
