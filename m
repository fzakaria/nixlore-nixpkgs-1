From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] satysfi: added a packages argument and the install script
Date: Fri, 10 Jan 2025 04:27:37 +0000
Message-ID: <372555.patch.d38d0a472911@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555/commits/d38d0a4729111450c0a6eb123bbd22e855c87f79
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satysfi/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
index b2a393939a60..908422c66c91 100644
--- a/pkgs/by-name/sa/satysfi/package.nix
+++ b/pkgs/by-name/sa/satysfi/package.nix
@@ -7,6 +7,8 @@
   lmodern,
   lmmath,
   which,
+  mergeSatysfiHash,
+  packages ? [ ],
 }:
 let
   camlpdf = ocamlPackages.camlpdf.overrideAttrs (o: {
@@ -33,6 +35,15 @@ let
   };
   ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   version = "0.0.11";
+  collectSATySFiPackages =
+    packages:
+    lib.foldl' (
+      acc: pkg:
+      if pkg != null && lib.elem pkg acc then
+        acc
+      else
+        acc ++ [ pkg ] ++ collectSATySFiPackages (pkg.dependencies or [ ])
+    ) [ ] packages;
 in
 ocamlPackages.buildDunePackage {
   pname = "satysfi";
@@ -85,6 +96,34 @@ ocamlPackages.buildDunePackage {
       $out/share/satysfi/dist/fonts/
     cp ${junicode}/share/fonts/truetype/Junicode-Regular.ttf \
       $out/share/satysfi/dist/fonts/Junicode.ttf
+
+    for pkg in ${
+      lib.concatStringsSep " " (map (p: "${p}/share/satysfi/dist") (collectSATySFiPackages packages))
+    }; do
+      if [ -d "$pkg" ]; then
+        for item in "$pkg"/*; do
+          bn="$(basename "$item")"
+          if [ "$bn" = "hash" ]; then
+            continue
+          fi
+          cp -r "$item" "$out/share/satysfi/dist/"
+        done
+
+        if [ -d "$pkg/hash" ]; then
+          for newHash in "$pkg/hash"/*.satysfi-hash; do
+            if [ -f "$newHash" ]; then
+              oldHash="$out/share/satysfi/dist/hash/$(basename "$newHash")"
+              if [ ! -f "$oldHash" ]; then
+                cp "$newHash" "$oldHash"
+              else
+                echo "Merging $newHash -> $oldHash"
+                ${lib.getExe mergeSatysfiHash} "$oldHash" "$newHash" "$oldHash"
+              fi
+            fi
+          done
+        fi
+      fi
+    done
   '';
 
   meta = {
