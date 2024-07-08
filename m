From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] SDL2_image_2_0: migrate to by-name
Date: Mon, 08 Jul 2024 15:51:26 +0000
Message-ID: <325568.patch.108d37991f17@nixpkgs.nixlore.dev>
In-Reply-To: <325568@nixpkgs.nixlore.dev>
References: <325568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325568/commits/108d37991f17054f036a6fffb3d113828081a0d6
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
index 67dc91b624c2..525ef43e9599 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23980,14 +23980,6 @@ with pkgs;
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
