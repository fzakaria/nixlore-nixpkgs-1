From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: 0.40.0 -> 0.41.1
Date: Fri, 20 Sep 2024 21:45:11 +0000
Message-ID: <343360.patch.1bbe1fee60c1@nixpkgs.nixlore.dev>
In-Reply-To: <343360@nixpkgs.nixlore.dev>
References: <343360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343360/commits/1bbe1fee60c10d628efbc639783197d1020c5463
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index a2f9a62ce378..a24860fb4d36 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -11,11 +11,11 @@
 }:
 let
   pname = "cursor";
-  version = "0.40.4";
+  version = "0.41.1";
   appKey = "230313mzl4w4u92";
   src = fetchurl {
-    url = "https://download.todesktop.com/${appKey}/cursor-0.40.4-build-2409052yfcjagw2-x86_64.AppImage";
-    hash = "sha256-ZURE8UoLPw+Qo1e4xuwXgc+JSwGrgb/6nfIGXMacmSg=";
+    url = "https://download.todesktop.com/${appKey}/cursor-0.41.1-build-2409189xe3envg5-x86_64.AppImage";
+    hash = "sha256-9zqktOR5UOMLkKLD1uJ8eNSujWnnyKAN9H8ejrgcfVU=";
   };
   appimageContents = appimageTools.extractType2 { inherit version pname src; };
 in
@@ -59,7 +59,7 @@ stdenvNoCC.mkDerivation {
         latestLinux="$(curl -s https://download.todesktop.com/${appKey}/latest-linux.yml)"
         version="$(echo "$latestLinux" | yq -r .version)"
         filename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))')"
-        update-source-version cursor "$version" "" "https://download.todesktop.com/${appKey}/$filename" --source-key=src.src
+        update-source-version code-cursor "$version" "" "https://download.todesktop.com/${appKey}/$filename" --source-key=src.src
       '';
     });
   };
