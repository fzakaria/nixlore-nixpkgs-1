From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.mutter: Add upstream-patch for wayland window-resizing issue
Date: Mon, 01 Apr 2024 07:46:04 +0000
Message-ID: <300634.patch.3e7cacf8c134@nixpkgs.nixlore.dev>
In-Reply-To: <300634@nixpkgs.nixlore.dev>
References: <300634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300634/commits/3e7cacf8c134fbec5c151a862f64fab0a556f914
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issue that maximized windows are resized/moved after unlock
(gdm)/suspend/dock/undock

Upstream issue: https://gitlab.gnome.org/GNOME/mutter/-/issues/1627
Upstream MR: https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/3601
---
 pkgs/desktops/gnome/core/mutter/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix
index 570d954766a0..cc4b6b66a258 100644
--- a/pkgs/desktops/gnome/core/mutter/default.nix
+++ b/pkgs/desktops/gnome/core/mutter/default.nix
@@ -63,6 +63,7 @@
 , graphene
 , wayland
 , wayland-protocols
+, fetchpatch
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -76,6 +77,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-UcMyS4qXX5luWsaTqzhWPElubxQubNM1e0lQ0lAzSHQ=";
   };
 
+  patches = [
+    # Workaround until v46.0 (merged) for https://gitlab.gnome.org/GNOME/mutter/-/issues/1627
+    # https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/3601
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/35335e65af75a58c8ca7f2bb3a325884155b34b1.patch";
+      hash = "sha256-PWQpGPdrVRyu2X/+QyFk0LfxIR3tm/UKgebeIOkZT1c=";
+    })
+  ];
+
   mesonFlags = [
     "-Degl_device=true"
     "-Dinstalled_tests=false" # TODO: enable these
