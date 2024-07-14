From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] SDL2_image_2_0: migrate to by-name
Date: Sun, 14 Jul 2024 20:48:04 +0000
Message-ID: <327204.patch.66fdcb2a8681@nixpkgs.nixlore.dev>
In-Reply-To: <327204@nixpkgs.nixlore.dev>
References: <327204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327204/commits/66fdcb2a8681732776e83398f3d93731625b726d
X-GitHub-Login: d-xo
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
index 0eb1d54b034c..8d9753601b43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23972,14 +23972,6 @@ with pkgs;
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
