From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-base: fix compilation
Date: Tue, 23 Jul 2024 16:45:55 +0000
Message-ID: <329452.patch.9c17c51d5127@nixpkgs.nixlore.dev>
In-Reply-To: <329452@nixpkgs.nixlore.dev>
References: <329452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329452/commits/9c17c51d51271470662dabd20dcd46dfc3bd8486
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wayland-scanner` is in `wayland.bin`.
This previously only worked as wayland propagated its `bin` output.

See #328804 for context.
---
 pkgs/development/libraries/gstreamer/base/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index e03b223f126b..6b1b258192b5 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -30,7 +30,7 @@
 , wayland-protocols
 , enableAlsa ? stdenv.isLinux
 , alsa-lib
-# TODO: fix once x86_64-darwin sdk updated
+  # TODO: fix once x86_64-darwin sdk updated
 , enableCocoa ? (stdenv.isDarwin && stdenv.isAarch64)
 , Cocoa
 , OpenGL
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals enableDocumentation [
     hotdoc
   ] ++ lib.optionals enableWayland [
-    wayland
+    wayland.bin
   ];
 
   buildInputs = [
