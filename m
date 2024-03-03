From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ondsel: init at 2024.1.0
Date: Sun, 03 Mar 2024 11:39:44 +0000
Message-ID: <292995.patch.f3430774696a@nixpkgs.nixlore.dev>
In-Reply-To: <292995@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995/commits/f3430774696aa5e52e892987a85d47e55fbd3e9a
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/ondsel.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/graphics/freecad/ondsel.nix

diff --git a/pkgs/applications/graphics/freecad/ondsel.nix b/pkgs/applications/graphics/freecad/ondsel.nix
new file mode 100644
index 000000000000..5e70ccd2ada2
--- /dev/null
+++ b/pkgs/applications/graphics/freecad/ondsel.nix
@@ -0,0 +1,43 @@
+{ lib
+, cmake
+, fetchFromGitHub
+, freecad
+, gfortran
+, makeDesktopItem
+, ninja
+, pkg-config
+, yaml-cpp
+}:
+let
+  ondsel = freecad.overrideAttrs (finalAttrs: previousAttrs: {
+
+    pname = "ondsel";
+    version = "2024.1.0";
+
+    src = fetchFromGitHub {
+      owner = "Ondsel-Development";
+      repo = "FreeCAD";
+      rev = finalAttrs.version;
+      hash = "sha256-1Xyj2ta9ukBzP/Be0qivm0nv4/s4GGPwV+O3Ukd/5mE=";
+      fetchSubmodules = true;
+    };
+
+    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
+      cmake
+      ninja
+      pkg-config
+      gfortran
+      yaml-cpp
+    ];
+
+    meta = with lib; {
+      # mainProgram = "freecad";
+      homepage = "https://ondsel.com/";
+      description = "General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler (Fork of FreeCAD)";
+      license = lib.licenses.lgpl2Plus;
+      maintainers = with lib.maintainers; [ viric gebner AndersonTorres pinpox ];
+      platforms = platforms.linux;
+    };
+  });
+in
+ondsel
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddde3fe748e7..1a4d47667111 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31688,6 +31688,8 @@ with pkgs;
       shiboken2;
   };
 
+  ondsel = callPackage ../applications/graphics/freecad/ondsel.nix {};
+
   freedv = callPackage ../applications/radio/freedv {
     inherit (darwin.apple_sdk.frameworks) AppKit AVFoundation Cocoa CoreMedia;
     codec2 = codec2.override {
