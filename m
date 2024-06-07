From: "useranon350" <useranon350@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add runtime dependencies to nvidia-settings runpath.
Date: Fri, 07 Jun 2024 23:29:21 +0000
Message-ID: <318131.patch.d0df02bb5c53@nixpkgs.nixlore.dev>
In-Reply-To: <318131@nixpkgs.nixlore.dev>
References: <318131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318131/commits/d0df02bb5c53239b1d1a0c206abbf028265976bd
X-GitHub-Login: useranon350
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/settings.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index df05a859b4c9..b4036b81c4d7 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -17,6 +17,7 @@ nvidia_x11: sha256:
 , libXxf86vm
 , libvdpau
 , librsvg
+, libglvnd
 , wrapGAppsHook3
 , addDriverRunpath
 , withGtk2 ? false
@@ -77,6 +78,12 @@ let
     };
   };
 
+  runtimeDependencies = [
+    libglvnd libXrandr
+  ];
+
+  runtimeLibraryPath = lib.makeLibraryPath runtimeDependencies;
+
 in
 
 stdenv.mkDerivation {
@@ -143,7 +150,7 @@ stdenv.mkDerivation {
 
   binaryName = if withGtk3 then ".nvidia-settings-wrapped" else "nvidia-settings";
   postFixup = ''
-    patchelf --set-rpath "$(patchelf --print-rpath $out/bin/$binaryName):$out/lib:${libXv}/lib" \
+    patchelf --set-rpath "$(patchelf --print-rpath $out/bin/$binaryName):$out/lib:${libXv}/lib:${runtimeLibraryPath}" \
       $out/bin/$binaryName
 
     addDriverRunpath $out/bin/$binaryName
