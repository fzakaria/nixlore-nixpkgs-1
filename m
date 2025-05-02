From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insync-nautilus: 3.8.7.50516 -> 3.9.5.60024
Date: Fri, 02 May 2025 16:35:39 +0000
Message-ID: <403671.patch.600a0d76d385@nixpkgs.nixlore.dev>
In-Reply-To: <403671@nixpkgs.nixlore.dev>
References: <403671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403671/commits/600a0d76d385e0d3b3f7816b4fdd2d1c58328c78
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insync-nautilus/package.nix | 29 +++++++++------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/in/insync-nautilus/package.nix b/pkgs/by-name/in/insync-nautilus/package.nix
index d0e3b3d934e4..e6d6b5e7cc87 100644
--- a/pkgs/by-name/in/insync-nautilus/package.nix
+++ b/pkgs/by-name/in/insync-nautilus/package.nix
@@ -1,47 +1,42 @@
 {
+  lib,
   stdenv,
   fetchurl,
-  lib,
   dpkg,
   nautilus-python,
-  insync-emblem-icons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "insync-nautilus";
-  version = lib.getVersion insync-emblem-icons;
+  version = "3.9.5.60024";
   pyproject = true;
 
   # Download latest from: https://www.insynchq.com/downloads/linux#nautilus
-
   src = fetchurl rec {
     urls = [
-      "https://cdn.insynchq.com/builds/linux/insync-nautilus_${finalAttrs.version}_all.deb"
-      "https://web.archive.org/web/20240409080611/${builtins.elemAt urls 0}"
+      "https://cdn.insynchq.com/builds/linux/${finalAttrs.version}/insync-nautilus_${finalAttrs.version}_all.deb"
+      "https://web.archive.org/web/20250502162242/${builtins.elemAt urls 0}"
     ];
-    hash = "sha256-aB1/ZzcQH3T1lviMZO8jXbtdbe4TW20f0TAcv4HDOGI=";
+    hash = "sha256-yfPZ58xWZknpCqE8cJ7e7fR4+nzsCdprgBFRL0U0LvM=";
   };
 
   nativeBuildInputs = [ dpkg ];
 
-  buildInputs = [
-    nautilus-python
-    insync-emblem-icons
-  ];
+  buildInputs = [ nautilus-python ];
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out
-    cp -R usr/share $out/
-    cp -rs "${insync-emblem-icons}"/share/icons $out/share/icons
+
+    cp -r usr $out
+
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ hellwolf ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ hellwolf ];
     homepage = "https://www.insynchq.com";
     description = "This package contains the Python extension and icons for integrating Insync with Nautilus";
   };
