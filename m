From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cudaPackages.nsight_systems: fix binary discovery
Date: Tue, 12 Nov 2024 16:59:17 +0000
Message-ID: <355470.patch.34136f47c4ad@nixpkgs.nixlore.dev>
In-Reply-To: <355470@nixpkgs.nixlore.dev>
References: <355470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355470/commits/34136f47c4adc14e5fa8b70b10fcfb8d649cf50f
X-GitHub-Login: Teofil98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the "#VERSION_RSPLIT#" error

(cherry picked from commit 88b047562543dad746c8fb3992193e859f99f7b5)
---
 pkgs/development/cuda-modules/cuda/overrides.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 3970830e7567..8b02a9dc0db3 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -330,6 +330,9 @@ filterAndCreateOverrides {
           for path in $rmPatterns; do
             rm -r "$path"
           done
+        ''
+        + ''
+          patchShebangs nsight-systems
         '';
       nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ qt.wrapQtAppsHook ];
       buildInputs = prevAttrs.buildInputs ++ [
@@ -358,6 +361,17 @@ filterAndCreateOverrides {
         "Qt 5 missing (<2022.4.2.1)" = !(versionOlder version "2022.4.2.1" -> qt5 != null);
         "Qt 6 missing (>=2022.4.2.1)" = !(versionAtLeast version "2022.4.2.1" -> qt6 != null);
       };
+      postInstall =
+        let
+          inherit (prevAttrs) version;
+          versionString = with lib.versions; "${majorMinor version}.${patch version}";
+        in
+        ''
+          moveToOutput 'nsight-systems/*/host-linux-*' "''${!outputBin}"
+          moveToOutput 'nsight-systems/*/target-linux-*' "''${!outputBin}"
+          substituteInPlace $bin/bin/nsys $bin/bin/nsys-ui \
+            --replace-fail 'nsight-systems-#VERSION_RSPLIT#' nsight-systems/${versionString}
+        '';
     };
 
   nvidia_driver =
