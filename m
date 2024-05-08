From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] SDL2_image_2_0: migrate to by-name
Date: Wed, 08 May 2024 05:00:04 +0000
Message-ID: <310017.patch.51d70050f2d5@nixpkgs.nixlore.dev>
In-Reply-To: <310017@nixpkgs.nixlore.dev>
References: <310017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310017/commits/51d70050f2d5e70e861d963f7432c655a5b68396
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_image_2_0/package.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix            |  8 --------
 2 files changed, 14 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/sd/SDL2_image_2_0/package.nix

diff --git a/pkgs/by-name/sd/SDL2_image_2_0/package.nix b/pkgs/by-name/sd/SDL2_image_2_0/package.nix
new file mode 100644
index 000000000000..c52a60637766
--- /dev/null
+++ b/pkgs/by-name/sd/SDL2_image_2_0/package.nix
@@ -0,0 +1,14 @@
+# Dependency of pygame, toppler
+{
+  lib,
+  SDL2_image,
+  fetchurl,
+}:
+
+SDL2_image.overrideAttrs (oldAttrs: {
+  version = "2.0.5";
+  src = fetchurl {
+    inherit (oldAttrs.src) url;
+    hash = "sha256-vdX24CZoL31+G+C2BRsgnaL0AqLdi9HEvZwlrSYxCNA";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4983c88a1da7..bd9e40bf8b01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24031,14 +24031,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
   };
 
-  # Pinned for pygame, toppler
-  SDL2_image_2_0 = SDL2_image.overrideAttrs (oldAttrs: {
-    version = "2.0.5";
-    src = fetchurl {
-      inherit (oldAttrs.src) url;
-      hash = "sha256-vdX24CZoL31+G+C2BRsgnaL0AqLdi9HEvZwlrSYxCNA";
-    };
-  });
   # Pinned for hedgewars:
   #   https://github.com/NixOS/nixpkgs/pull/274185#issuecomment-1856764786
   SDL2_image_2_6 = SDL2_image.overrideAttrs (oldAttrs: {
