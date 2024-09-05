From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpv: set swift to swiftPackages.swift
Date: Thu, 05 Sep 2024 23:20:59 +0000
Message-ID: <339927.patch.44d9d9715fdc@nixpkgs.nixlore.dev>
In-Reply-To: <339927@nixpkgs.nixlore.dev>
References: <339927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339927/commits/44d9d9715fdcaa8709d7413cd22c4d03f7dc26f0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index bfdc4df54da4..4367246ff1ce 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -53,6 +53,7 @@
   nixosTests,
   nv-codec-headers-11,
   openalSoft,
+  overrideSDK,
   pipewire,
   pkg-config,
   python3,
@@ -60,7 +61,7 @@
   shaderc, # instead of spirv-cross
   speex,
   stdenv,
-  swift,
+  swiftPackages,
   testers,
   vapoursynth,
   vulkan-headers,
@@ -70,10 +71,6 @@
   wayland-scanner,
   xcbuild,
   zimg,
-
-  overrideSDK,
-  swiftPackages, # TODO: set swift to match swiftPackages
-
   # Boolean
   alsaSupport ? stdenv.isLinux,
   archiveSupport ? true,
@@ -174,7 +171,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   # Ensure we reference 'lib' (not 'out') of Swift.
   preConfigure = lib.optionalString swiftSupport ''
-    export SWIFT_LIB_DYNAMIC="${lib.getLib swift.swift}/lib/swift/macosx"
+    export SWIFT_LIB_DYNAMIC="${lib.getLib swiftPackages.swift.swift}/lib/swift/macosx"
   '';
 
   mesonFlags =
@@ -211,7 +208,7 @@ stdenv'.mkDerivation (finalAttrs: {
       buildPackages.darwin.sigtool
       xcbuild.xcrun
     ]
-    ++ lib.optionals swiftSupport [ swift ]
+    ++ lib.optionals swiftSupport [ swiftPackages.swift ]
     ++ lib.optionals waylandSupport [ wayland-scanner ];
 
   buildInputs =
