From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-viewer: 3.06 -> 3.08
Date: Sun, 01 Dec 2024 14:40:49 +0000
Message-ID: <360782.patch.490f3c528689@nixpkgs.nixlore.dev>
In-Reply-To: <360782@nixpkgs.nixlore.dev>
References: <360782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360782/commits/490f3c528689cd038d1b337534374744a30e6a40
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arunsivaramanneo/gpu-viewer/compare/refs/tags/v3.06...v3.08

Changelog: https://github.com/arunsivaramanneo/GPU-Viewer/releases/tag/v3.08
---
 pkgs/by-name/gp/gpu-viewer/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
index 83d54b1e9155..7e3420a68396 100644
--- a/pkgs/by-name/gp/gpu-viewer/package.nix
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -22,11 +22,14 @@
   lsb-release,
   mesa-demos,
   vdpauinfo,
+
+  # passthru
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "gpu-viewer";
-  version = "3.06";
+  version = "3.08";
 
   format = "other";
 
@@ -34,7 +37,7 @@ python3Packages.buildPythonApplication rec {
     owner = "arunsivaramanneo";
     repo = "gpu-viewer";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vFU2VdafY1HmPGRa20PwT6n+Xf4bKBzKJ5jWpvwyMWg=";
+    hash = "sha256-P1zA/sjE4w2pdRDtJ8pGi4Rf8o4EmiRo6j17BRNu0IA=";
   };
 
   nativeBuildInputs = [
@@ -78,6 +81,10 @@ python3Packages.buildPythonApplication rec {
       ''${gappsWrapperArgs[@]}
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://github.com/arunsivaramanneo/GPU-Viewer";
     description = "Front-end to glxinfo, vulkaninfo, clinfo and es2_info";
