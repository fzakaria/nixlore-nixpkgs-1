From: "April Grimoire" <april@aprilg.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinymist: add runtime libraries for tinymist-viewer on Linux
Date: Fri, 11 Dec 2026 19:18:42 +0000
Message-ID: <600967.patch.b81573347167@nixpkgs.nixlore.dev>
In-Reply-To: <600967@nixpkgs.nixlore.dev>
References: <600967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600967/commits/b815733471677b770fe3331e33a44d4bc54b955b
X-GitHub-Login: AprilGrimoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/ti/tinymist/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/ti/tinymist/package.nix b/pkgs/by-name/ti/tinymist/package.nix
index af0232ecf600..2bcae106d1de 100644
--- a/pkgs/by-name/ti/tinymist/package.nix
+++ b/pkgs/by-name/ti/tinymist/package.nix
@@ -9,6 +9,16 @@
   versionCheckHook,
   nix-update-script,
   vscode-extensions,
+  fontconfig,
+  libGL,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -80,6 +90,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
   );
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        fontconfig
+        libGL
+        libx11
+        libxcb
+        libxcursor
+        libxi
+        libxinerama
+        libxkbcommon
+        vulkan-loader
+        wayland
+      ]
+    } $out/bin/tinymist-viewer
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
