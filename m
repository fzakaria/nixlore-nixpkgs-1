From: "Benjamin LeBrun" <17264415+bglebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Bumped multiviewer version, added update script
Date: Tue, 20 Aug 2024 06:34:50 +0000
Message-ID: <336005.patch.e0810401e6f6@nixpkgs.nixlore.dev>
In-Reply-To: <336005@nixpkgs.nixlore.dev>
References: <336005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336005/commits/e0810401e6f60bf06fa345b64412e1f398612145
X-GitHub-Login: bglebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/multiviewer-for-f1/default.nix      | 32 +++++++++++++++++--
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
index 9078a4dc7ef9..7f09e4c1a2cf 100644
--- a/pkgs/applications/video/multiviewer-for-f1/default.nix
+++ b/pkgs/applications/video/multiviewer-for-f1/default.nix
@@ -20,18 +20,19 @@
 , nspr
 , nss
 , pango
+, writeScript
 , xorg
 }:
 let
-  id = "180492850";
+  id = "182296295";
 in
 stdenvNoCC.mkDerivation rec {
   pname = "multiviewer-for-f1";
-  version = "1.35.2";
+  version = "1.35.4";
 
   src = fetchurl {
     url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";
-    sha256 = "sha256-V1+kMgfbgDS47YNIotmzrh2Hry5pvdQvrzWwuKJY1oM=";
+    sha256 = "sha256-aDkuv4Zn2T/jS7rMRz6aR+110mfWgnkUJfx0LLP+Txg=";
   };
 
   nativeBuildInputs = [
@@ -90,6 +91,31 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = writeScript "update-multiviewer-for-f1" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl common-updater-scripts
+
+    set -eu -o pipefail
+
+    # Check download page for latest .deb
+    link=$(curl -s "https://multiviewer.app/download" `
+    | grep -Poi 'https:\/\/releases.multiviewer.app\/download\/*\d+\/multiviewer-for-f1_\d+\.\d+\.\d+_amd64.deb' `
+    | head -1)
+
+    # Pre-calculate package hash
+    hash=$(nix-prefetch-url --type sha256 $link)
+
+    # Current package version
+    version=$(echo $link | grep -Poi '(\d+\.\d+\.\d+)')
+
+    # Build ID
+    id=$(echo $link | grep -Pio '(?<=\/)(\d+)(?=\/)')
+
+    # Update ID and version in source
+    update-source-version --version-key=id "$id"
+    update-source-version ${pname} "$version" "$hash" --system=x86_64-linux
+  '';
+
   meta = with lib; {
     description = "Unofficial desktop client for F1 TV®";
     homepage = "https://multiviewer.app";
