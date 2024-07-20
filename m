From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vipsdisp: fix build with clang
Date: Sat, 20 Jul 2024 15:12:36 +0000
Message-ID: <328683.patch.40321f03b4cb@nixpkgs.nixlore.dev>
In-Reply-To: <328683@nixpkgs.nixlore.dev>
References: <328683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328683/commits/40321f03b4cb61747c96385ec7decfb4f42b416d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with clang due to trying to declare a variable in a case. Clang requires it to be in a new block.
---
 pkgs/applications/graphics/vipsdisp/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/graphics/vipsdisp/default.nix b/pkgs/applications/graphics/vipsdisp/default.nix
index 9d0a75767289..fdfb17d20542 100644
--- a/pkgs/applications/graphics/vipsdisp/default.nix
+++ b/pkgs/applications/graphics/vipsdisp/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, fetchpatch2
 , meson
 , ninja
 , pkg-config
@@ -21,6 +22,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-a8wqDTVZnhqk0zHAuGvwjtJTM0irN2tkRIjx6sIteV0=";
   };
 
+  patches = [
+    # Fixes build with clang
+    (fetchpatch2 {
+      url = "https://github.com/jcupitt/vipsdisp/commit/e95888153838d6e58d5b9fd7c08e3d03db38e8b1.patch?full_index=1";
+      hash = "sha256-MtQ9AMvl2MkHSLyOuwFVbmNiCEoPPnrK3EoUdvqEtOo=";
+    })
+  ];
+
   postPatch = ''
     chmod +x ./meson_post_install.py
     patchShebangs ./meson_post_install.py
