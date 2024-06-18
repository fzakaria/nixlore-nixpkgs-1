From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xrgears: format
Date: Tue, 18 Jun 2024 00:45:06 +0000
Message-ID: <320650.patch.58a31f09b8d2@nixpkgs.nixlore.dev>
In-Reply-To: <320650@nixpkgs.nixlore.dev>
References: <320650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320650/commits/58a31f09b8d2b25035f9deb0face05890381daf3
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/xr/xrgears/package.nix | 46 ++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/xr/xrgears/package.nix b/pkgs/by-name/xr/xrgears/package.nix
index 2d60f6aa2ec6..82a801a54be0 100644
--- a/pkgs/by-name/xr/xrgears/package.nix
+++ b/pkgs/by-name/xr/xrgears/package.nix
@@ -1,19 +1,21 @@
-{ lib, stdenv
-, fetchFromGitLab
-, glm
-, glslang
-, meson
-, ninja
-, openxr-loader
-, pkg-config
-, vulkan-headers
-, vulkan-loader
-, xxd
-, SDL2
-, makeWrapper
-, libGL
-, glib
-, unstableGitUpdater
+{
+  SDL2,
+  fetchFromGitLab,
+  glib,
+  glm,
+  glslang,
+  lib,
+  libGL,
+  makeWrapper,
+  meson,
+  ninja,
+  openxr-loader,
+  pkg-config,
+  stdenv,
+  unstableGitUpdater,
+  vulkan-headers,
+  vulkan-loader,
+  xxd,
 }:
 
 stdenv.mkDerivation {
@@ -47,7 +49,12 @@ stdenv.mkDerivation {
 
   fixupPhase = ''
     wrapProgram $out/bin/xrgears \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ SDL2 libGL ]}
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          SDL2
+          libGL
+        ]
+      }
   '';
 
   passthru.updateScript = unstableGitUpdater { };
@@ -58,6 +65,9 @@ stdenv.mkDerivation {
     mainProgram = "xrgears";
     platforms = platforms.linux;
     license = licenses.mit;
-    maintainers = with maintainers; [ expipiplus1 Scrumplex ];
+    maintainers = with maintainers; [
+      expipiplus1
+      Scrumplex
+    ];
   };
 }
