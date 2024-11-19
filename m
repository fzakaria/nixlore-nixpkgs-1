From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nzportable.updateScript: dehardcode attrPath and allow for more parameters
Date: Tue, 19 Nov 2024 08:49:59 +0000
Message-ID: <357199.patch.ba6bdc41957d@nixpkgs.nixlore.dev>
In-Reply-To: <357199@nixpkgs.nixlore.dev>
References: <357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357199/commits/ba6bdc41957db23da60abc7a8074f21ce8ebf3ab
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzportable/update.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nz/nzportable/update.nix b/pkgs/by-name/nz/nzportable/update.nix
index 03c4a1cd1e5a..12f44c0ebb25 100644
--- a/pkgs/by-name/nz/nzportable/update.nix
+++ b/pkgs/by-name/nz/nzportable/update.nix
@@ -18,8 +18,9 @@ lib.getExe (writeShellApplication {
   text = ''
     youngest=0
     update() {
-      repo=$1
-      tag=$2
+      attr=$1; shift
+      repo=$1; shift
+      tag=$1; shift
 
       prefetch=$(nix-prefetch-git "https://github.com/nzp-team/$repo" --rev "$tag")
 
@@ -31,11 +32,11 @@ lib.getExe (writeShellApplication {
         youngest=$timestamp
       fi
 
-      update-source-version "$UPDATE_NIX_ATTR_PATH.$repo" "0-unstable-$timestamp" "$hash" --rev="$rev"
+      update-source-version "$attr" "0-unstable-$timestamp" "$hash" --rev="$rev" "$@"
     }
 
-    update fteqw bleeding-edge
-    update assets newest
-    update quakec bleeding-edge
+    update nzportable.fteqw fteqw bleeding-edge
+    update nzportable.assets assets newest
+    update nzportable.quakec quakec bleeding-edge
   '';
 })
