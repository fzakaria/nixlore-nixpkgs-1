From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] SDL2_image_2_6: migrate to by-name
Date: Wed, 08 May 2024 05:00:05 +0000
Message-ID: <310017.patch.de959886401f@nixpkgs.nixlore.dev>
In-Reply-To: <310017@nixpkgs.nixlore.dev>
References: <310017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310017/commits/de959886401f65432d944b9d29e5ff7f622c4a58
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_image_2_6/package.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix            | 10 ----------
 2 files changed, 15 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/sd/SDL2_image_2_6/package.nix

diff --git a/pkgs/by-name/sd/SDL2_image_2_6/package.nix b/pkgs/by-name/sd/SDL2_image_2_6/package.nix
new file mode 100644
index 000000000000..ef57e146098e
--- /dev/null
+++ b/pkgs/by-name/sd/SDL2_image_2_6/package.nix
@@ -0,0 +1,15 @@
+# Dependency for hedgewars:
+# https://github.com/NixOS/nixpkgs/pull/274185#issuecomment-1856764786
+{
+  lib,
+  SDL2_image,
+  fetchurl,
+}:
+
+SDL2_image.overrideAttrs (oldAttrs: {
+  version = "2.6.3";
+  src = fetchurl {
+    inherit (oldAttrs.src) url;
+    hash = "sha256-kxyb5b8dfI+um33BV4KLfu6HTiPH8ktEun7/a0g2MSw=";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd9e40bf8b01..42123aae7bed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24031,16 +24031,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
   };
 
-  # Pinned for hedgewars:
-  #   https://github.com/NixOS/nixpkgs/pull/274185#issuecomment-1856764786
-  SDL2_image_2_6 = SDL2_image.overrideAttrs (oldAttrs: {
-    version = "2.6.3";
-    src = fetchurl {
-      inherit (oldAttrs.src) url;
-      hash = "sha256-kxyb5b8dfI+um33BV4KLfu6HTiPH8ktEun7/a0g2MSw=";
-    };
-  });
-
   sdrplay = callPackage ../applications/radio/sdrplay { };
 
   sdr-j-fm = libsForQt5.callPackage ../applications/radio/sdr-j-fm { };
