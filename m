From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uiua{,-unstable}: add windowSupport option
Date: Sun, 05 Jan 2025 02:18:54 +0000
Message-ID: <371040.patch.e75958d0b2c5@nixpkgs.nixlore.dev>
In-Reply-To: <371040@nixpkgs.nixlore.dev>
References: <371040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371040/commits/e75958d0b2c57213bb4955388cc9c0b81217751a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/package.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 267b6dd35c68..87a0bbccf4b1 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -12,6 +12,11 @@
   audioSupport ? true,
   alsa-lib,
   webcamSupport ? false,
+  libGL,
+  libxkbcommon,
+  wayland,
+  xorg,
+  windowSupport ? false,
 
   runCommand,
 }:
@@ -49,7 +54,24 @@ lib.fix (
     buildFeatures =
       [ "libffi/system" ] # force libffi to be linked dynamically instead of rebuilding it
       ++ lib.optional audioSupport "audio"
-      ++ lib.optional webcamSupport "webcam";
+      ++ lib.optional webcamSupport "webcam"
+      ++ lib.optional windowSupport "window";
+
+    postFixup =
+      let
+        runtimeDependencies = lib.optionals windowSupport [
+          libGL
+          libxkbcommon
+          wayland
+          xorg.libX11
+          xorg.libXcursor
+          xorg.libXi
+          xorg.libXrandr
+        ];
+      in
+      lib.optionalString (runtimeDependencies != [ ] && stdenv.hostPlatform.isLinux) ''
+        patchelf --add-rpath ${lib.makeLibraryPath runtimeDependencies} $out/bin/uiua
+      '';
 
     nativeInstallCheckInputs = [ versionCheckHook ];
     versionCheckProgramArg = "--version";
