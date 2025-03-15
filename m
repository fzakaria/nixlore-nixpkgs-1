From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotube: 4.0.0 -> 4.0.2
Date: Sat, 15 Mar 2025 17:57:30 +0000
Message-ID: <390194.patch.4a53aca1b958@nixpkgs.nixlore.dev>
In-Reply-To: <390194@nixpkgs.nixlore.dev>
References: <390194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390194/commits/4a53aca1b9585c19e347ede37baf247d76b78789
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotube/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index f1803cde2c6e..09625fbd415f 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spotube";
-  version = "4.0.0";
+  version = "4.0.2";
 
   src = finalAttrs.passthru.sources.${stdenv.hostPlatform.system};
 
@@ -84,28 +84,29 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.sources =
     let
       fetchArtifact =
-        { filename, hash }:
+        { suffix, hash }:
         fetchurl {
-          url = "https://github.com/KRTirtho/spotube/releases/download/v${finalAttrs.version}/${filename}";
+          name = "Spotube-${finalAttrs.version}-${suffix}";
+          url = "https://github.com/KRTirtho/spotube/releases/download/v${finalAttrs.version}/Spotube-${suffix}";
           inherit hash;
         };
     in
     {
       "aarch64-linux" = fetchArtifact {
-        filename = "Spotube-linux-aarch64.deb";
-        hash = "sha256-q+0ah6C83zVdrWWMmaBvZebRQP0Ie83Ewp7hjnp2NPw=";
+        suffix = "linux-aarch64.deb";
+        hash = "sha256-zoJ0WPui6KdUyML47RbEBNySTZ8FvStYAOj1mndjh1s=";
       };
       "x86_64-linux" = fetchArtifact {
-        filename = "Spotube-linux-x86_64.deb";
-        hash = "sha256-pk+xi7y0Qilmzk70T4u747zzFn4urZ6Kwuiqq+/q8uM=";
+        suffix = "linux-x86_64.deb";
+        hash = "sha256-SM/lWUhXe20FCgneegn5As5a53YBsoDIMfIYhRBHWjI=";
       };
       "x86_64-darwin" = fetchArtifact {
-        filename = "Spotube-macos-universal.dmg";
-        hash = "sha256-ielRdH+D1QdrKH4OxQFdw6rpzURBs/dRf/synS/Vrdk=";
+        suffix = "macos-universal.dmg";
+        hash = "sha256-0eNeMpC8usPfbuh2aj43n6KLysRQ55yLdOT7Z5faVLU=";
       };
       "aarch64-darwin" = fetchArtifact {
-        filename = "Spotube-macos-universal.dmg";
-        hash = "sha256-ielRdH+D1QdrKH4OxQFdw6rpzURBs/dRf/synS/Vrdk=";
+        suffix = "macos-universal.dmg";
+        hash = "sha256-0eNeMpC8usPfbuh2aj43n6KLysRQ55yLdOT7Z5faVLU=";
       };
     };
 
