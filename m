From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] xdg-desktop-portal-cosmic: fix package tests after ashpd API updates
Date: Sat, 01 Mar 2025 20:18:26 +0000
Message-ID: <386198.patch.a7cb4b51d530@nixpkgs.nixlore.dev>
In-Reply-To: <386198@nixpkgs.nixlore.dev>
References: <386198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386198/commits/a7cb4b51d53095f0f6dc48f089c72efacda72cc9
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply upstream patch to fix compilation errors in example code that were causing
test failures. The issues were related to API changes in the ashpd dependency
---
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 24ff66d7fc0c..abe32972b3b6 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch,
   libcosmicAppHook,
   pkg-config,
   util-linux,
@@ -48,6 +49,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkInputs = [ gst_all_1.gstreamer ];
 
+  # TODO: Remove this when updating to the next version
+  patches = [
+    (fetchpatch {
+      name = "cosmic-portal-fix-examples-after-ashpd-api-update.patch";
+      url = "https://github.com/pop-os/xdg-desktop-portal-cosmic/commit/df831ce7a48728aa9094fa1f30aed61cf1cc6ac3.diff?full_index=1";
+      hash = "sha256-yRrB3ds9TtN1OBZEZbnE6h2fkPyP4PP2IJ17n+0ugEo=";
+    })
+  ];
+
   # Also modifies the functionality by replacing 'false' with 'true' to enable the portal to start properly.
   postPatch = ''
     substituteInPlace data/org.freedesktop.impl.portal.desktop.cosmic.service \
