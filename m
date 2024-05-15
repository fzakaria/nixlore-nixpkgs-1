From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: cherry-pick for pkg-config generation
Date: Wed, 15 May 2024 08:52:21 +0000
Message-ID: <311886.patch.b8a0acbcdf52@nixpkgs.nixlore.dev>
In-Reply-To: <311886@nixpkgs.nixlore.dev>
References: <311886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311886/commits/b8a0acbcdf52ce4352592b7c49dc2512e0d12a1c
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xwayland generates a pkg-config file that trips up CMake since it
includes a include directive where the include directory does not exist.
Cherry-pick a patch from the upstream PR to fix pkg-config generation.
---
 pkgs/servers/x11/xorg/xwayland.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
index 66a71c1fa3be..adc85cb566f8 100644
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ b/pkgs/servers/x11/xorg/xwayland.nix
@@ -63,6 +63,13 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/317712eb5a1aa4a1c3d737a8fcaee57add9981c9.patch";
       hash = "sha256-TZo38Pyr9IJUF+3bqlmF4M84XGgo9G6WFTvbaP9r0XU=";
     })
+    # Backport fix for pkg-config generation to make CMake happy
+    # FIXME: remove when merged
+    # Upstream PR: https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/1543
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/8cb1c21a4240a5b6bf4aeeef51819639b4e0ad24.patch";
+      hash = "sha256-MZPP9QgYO4RFJ/vcjkpu7SVSo5Dh09ZdZjOwTopjdYQ=";
+    })
   ];
 
   depsBuildBuild = [
