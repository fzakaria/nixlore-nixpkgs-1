From: =?utf-8?q?Ji=C5=99=C3=AD_=C5=A0tefka?= <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] beeper: 3.109.1 -> 3.110.1 (#361944)
Date: Sat, 07 Dec 2024 23:47:20 +0000
Message-ID: <362977.patch.cff804bf58fe@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/cff804bf58feec36ea0ce92a09966d20122629ed
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* beeper: Use download.beeper.com in update script

Related discussion:
  - https://github.com/NixOS/nixpkgs/pull/361944#issuecomment-2521919969
  - https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1730304937

* beeper: 1.109.1 -> 3.110.1
---
 pkgs/by-name/be/beeper/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index a71dfe1b3083..407a20b8433e 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -10,10 +10,10 @@
 }:
 let
   pname = "beeper";
-  version = "3.109.1";
+  version = "3.110.1";
   src = fetchurl {
-    url = "https://download.todesktop.com/2003241lzgn20jd/beeper-3.109.1-build-240923466rji1i4-x86_64.AppImage";
-    hash = "sha256-RXpoOgnoPmNID5Jx/lNxqsHsifFSS9dZzhjSu8kGtXc=";
+    url = "https://download.beeper.com/versions/3.110.1/linux/appImage/x64";
+    hash = "sha256-AwPYwA93zOxExxhkLpCUKsQC/ylKSAygdHBUjd5ZKZk=";
   };
   appimage = appimageTools.wrapType2 {
     inherit version pname src;
@@ -58,8 +58,7 @@ stdenvNoCC.mkDerivation rec {
         set -o errexit
         latestLinux="$(curl -s https://download.todesktop.com/2003241lzgn20jd/latest-linux.yml)"
         version="$(echo "$latestLinux" | yq -r .version)"
-        filename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))')"
-        update-source-version beeper "$version" "" "https://download.todesktop.com/2003241lzgn20jd/$filename" --source-key=src.src
+        update-source-version beeper "$version" "" "https://download.beeper.com/versions/$version/linux/appImage/x64" --source-key=src.src
       '';
     });
   };
