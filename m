From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gpu-viewer: format
Date: Fri, 04 Oct 2024 22:05:53 +0000
Message-ID: <346529.patch.45865859e95f@nixpkgs.nixlore.dev>
In-Reply-To: <346529@nixpkgs.nixlore.dev>
References: <346529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346529/commits/45865859e95f0609c707903e7bf9bfdd76c8b7db
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-viewer/package.nix | 46 +++++++++++++++-----------
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
index 24255bccde19..e5c92c34bcea 100644
--- a/pkgs/by-name/gp/gpu-viewer/package.nix
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -1,20 +1,21 @@
-{ lib
-, fetchFromGitHub
-, pkg-config
-, meson
-, ninja
-, gtk4
-, libadwaita
-, python3Packages
-, gobject-introspection
-, vulkan-tools
-, python3
-, wrapGAppsHook4
-, gdk-pixbuf
-, lsb-release
-, mesa-demos
-, vdpauinfo
-, clinfo
+{
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  meson,
+  ninja,
+  gtk4,
+  libadwaita,
+  python3Packages,
+  gobject-introspection,
+  vulkan-tools,
+  python3,
+  wrapGAppsHook4,
+  gdk-pixbuf,
+  lsb-release,
+  mesa-demos,
+  vdpauinfo,
+  clinfo,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -55,7 +56,15 @@ python3.pkgs.buildPythonApplication rec {
 
   postFixup = ''
     makeWrapper ${python3.interpreter} $out/bin/gpu-viewer \
-      --prefix PATH : "${lib.makeBinPath [ clinfo lsb-release mesa-demos vdpauinfo vulkan-tools ]}" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          clinfo
+          lsb-release
+          mesa-demos
+          vdpauinfo
+          vulkan-tools
+        ]
+      }" \
       --add-flags "$out/share/gpu-viewer/Files/GPUViewer.py" \
       --prefix PYTHONPATH : "$PYTHONPATH" \
       --chdir "$out/share/gpu-viewer/Files" \
@@ -63,7 +72,6 @@ python3.pkgs.buildPythonApplication rec {
       ''${gappsWrapperArgs[@]}
   '';
 
-
   meta = with lib; {
     homepage = "https://github.com/arunsivaramanneo/GPU-Viewer";
     description = "Front-end to glxinfo, vulkaninfo, clinfo and es2_info";
