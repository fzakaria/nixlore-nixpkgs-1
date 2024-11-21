From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gst_all_1.gst-plugins-rs: remove `--timeout-multiplier`
Date: Thu, 21 Nov 2024 03:11:40 +0000
Message-ID: <357752.patch.e02872f2a0e3@nixpkgs.nixlore.dev>
In-Reply-To: <357752@nixpkgs.nixlore.dev>
References: <357752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357752/commits/e02872f2a0e397ca20a06889c00a6b47cdd71080
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unnecessary as of 54522e10d558fa88e032d24b426ec788d34a70ec.
---
 pkgs/development/libraries/gstreamer/rs/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index 187d1a048697..8c32204d9704 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -240,8 +240,7 @@ stdenv.mkDerivation (finalAttrs: {
     export CSOUND_LIB_DIR=${lib.getLib csound}/lib
   '';
 
-  # give meson longer before timing out for tests
-  mesonCheckFlags = [ "--verbose" "--timeout-multiplier" "12" ];
+  mesonCheckFlags = [ "--verbose" ];
 
   doInstallCheck = (lib.elem "webp" selectedPlugins) && !stdenv.hostPlatform.isStatic &&
     stdenv.hostPlatform.isElf;
