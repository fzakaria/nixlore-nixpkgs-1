From: "Benjamin LeBrun" <17264415+bglebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Fix update script to perform check
Date: Wed, 21 Aug 2024 04:14:15 +0000
Message-ID: <336246.patch.4c4d96e20f17@nixpkgs.nixlore.dev>
In-Reply-To: <336246@nixpkgs.nixlore.dev>
References: <336246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336246/commits/4c4d96e20f178ddb936deceeaa0c45d985f6d38c
X-GitHub-Login: bglebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks if the version pulled from our metadata API is the same as the current version, preventing a pull of the package if an update is not necessary.
---
 .../video/multiviewer-for-f1/default.nix          | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
index a0c8e858b7db..4ac2fd7adf06 100644
--- a/pkgs/applications/video/multiviewer-for-f1/default.nix
+++ b/pkgs/applications/video/multiviewer-for-f1/default.nix
@@ -104,12 +104,15 @@ stdenvNoCC.mkDerivation rec {
     id=$(echo $latest | jq -r '.downloads[] | select(.platform=="linux_deb").id')
     version=$(echo $latest | jq -r '.version')
 
-    # Pre-calculate package hash
-    hash=$(nix-prefetch-url --type sha256 $link)
-
-    # Update ID and version in source
-    update-source-version ${pname} "$id" --version-key=id
-    update-source-version ${pname} "$version" "$hash" --system=x86_64-linux
+    if [ "$version" != "${version}" ] 
+    then
+      # Pre-calculate package hash
+      hash=$(nix-prefetch-url --type sha256 $link)
+  
+      # Update ID and version in source
+      update-source-version ${pname} "$id" --version-key=id
+      update-source-version ${pname} "$version" "$hash" --system=x86_64-linux
+    fi
   '';
 
   meta = with lib; {
