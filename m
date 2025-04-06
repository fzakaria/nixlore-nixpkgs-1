From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-base: fix darwin build
Date: Sun, 06 Apr 2025 21:46:39 +0000
Message-ID: <396658.patch.b93fa8231064@nixpkgs.nixlore.dev>
In-Reply-To: <396658@nixpkgs.nixlore.dev>
References: <396658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396658/commits/b93fa82310644ce2c53971eb03358c48c6784337
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable `xi` and `xvideo` since the platform is not using X11.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/libraries/gstreamer/base/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index d9acfa47cbe0..673aa28cb8ff 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -153,7 +153,11 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
       "-Dtests=disabled"
     ]
-    ++ lib.optional (!enableX11) "-Dx11=disabled"
+    ++ lib.optionals (!enableX11) [
+      "-Dx11=disabled"
+      "-Dxi=disabled"
+      "-Dxvideo=disabled"
+    ]
     # TODO How to disable Wayland?
     ++ lib.optional (!enableGl) "-Dgl=disabled"
     ++ lib.optional (!enableAlsa) "-Dalsa=disabled"
