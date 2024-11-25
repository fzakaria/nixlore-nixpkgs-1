From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: fix webkit2gtk
Date: Mon, 25 Nov 2024 10:34:43 +0000
Message-ID: <358948.patch.047d14599900@nixpkgs.nixlore.dev>
In-Reply-To: <358948@nixpkgs.nixlore.dev>
References: <358948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358948/commits/047d145999002ae57cd4d0acb6d0592dfb5db60a
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix           | 15 +++++++++++++++
 ...ream-CMakeLists-Link-against-webkit2gtk-.patch |  2 +-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 6bf780911104..9ff5e6a1e490 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -2,6 +2,9 @@
   lib,
   fetchFromGitHub,
   bambu-studio,
+  webkitgtk_4_0,
+  webkitgtk_4_1,
+  pkg-config,
 }:
 bambu-studio.overrideAttrs (
   finalAttrs: previousAttrs: {
@@ -15,6 +18,18 @@ bambu-studio.overrideAttrs (
       hash = "sha256-h+cHWhrp894KEbb3ic2N4fNTn13WlOSYoMsaof0RvRI=";
     };
 
+    nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
+      pkg-config
+    ];
+
+    buildInputs = (lib.remove webkitgtk_4_0 previousAttrs.buildInputs or [ ]) ++ [
+      webkitgtk_4_1
+    ];
+
+    cmakeFlags = (previousAttrs.cmakeFlags or [ ]) ++ [
+      "-DUSE_WEBKIT_4_1=ON"
+    ];
+
     patches = [
       # Fix for webkitgtk linking
       ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
diff --git a/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch b/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
index 15f1bf8f0b59..4497271938b5 100644
--- a/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
+++ b/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
@@ -23,7 +23,7 @@ index 9c5cb96..e92a0e3 100644
  
 +# We link against webkit2gtk symbols in src/slic3r/GUI/Widgets/WebView.cpp
 +if (CMAKE_SYSTEM_NAME STREQUAL "Linux")
-+    target_link_libraries(libslic3r_gui "-lwebkit2gtk-4.0")
++    target_link_libraries(libslic3r_gui "-lwebkit2gtk-4.1")
 +endif ()
 +
  # Link the resources dir to where Slic3r GUI expects it
