From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qgis{,-ltr}: require big-parallel system feature
Date: Wed, 21 May 2025 01:57:22 +0000
Message-ID: <409257.patch.a387fb2b71c2@nixpkgs.nixlore.dev>
In-Reply-To: <409257@nixpkgs.nixlore.dev>
References: <409257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409257/commits/a387fb2b71c2a0f169a991c2da4058cadf84b932
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 3 +++
 pkgs/applications/gis/qgis/unwrapped.nix     | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index a6a9cd67e980..264dce8ac66f 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -197,6 +197,9 @@ mkDerivation rec {
     done
   '';
 
+  # >9k objects, >3h build time on a normal build slot
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = with lib; {
     description = "Free and Open Source Geographic Information System";
     homepage = "https://www.qgis.org";
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 31c9302518a2..9e3f69a1ec40 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -193,6 +193,9 @@ mkDerivation rec {
     done
   '';
 
+  # >9k objects, >3h build time on a normal build slot
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = with lib; {
     description = "Free and Open Source Geographic Information System";
     homepage = "https://www.qgis.org";
