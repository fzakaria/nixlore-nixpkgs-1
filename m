From: "Charlie B" <charlie@charliebatten.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] prusa-slicer: Fix eigen url and hash
Date: Tue, 19 Nov 2024 16:49:46 +0000
Message-ID: <357331.patch.fc335660d5af@nixpkgs.nixlore.dev>
In-Reply-To: <357331@nixpkgs.nixlore.dev>
References: <357331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357331/commits/fc335660d5afd8516b7976aef2470a6fc766507c
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 1f142828dbfe..1ee5446b0ba2 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -50,7 +50,7 @@ let
       sha256 = "sha256-C02P3D363UwF0NM6R4D4c6yE5ZZxCcu5CpUaoTOxh7E=";
     };
   });
-  eigen = eigen.overrideAttrs (old: {
+  eigen-prusa = eigen.overrideAttrs (old: {
     name = "eigen-3.3.7";
     src = fetchurl {
       url = "https://gitlab.com/libeigen/eigen/-/archive/3.3.7/eigen-3.3.7.tar.gz";
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     cgal
     curl
     dbus
-    eigen
+    eigen-prusa
     expat
     glew
     glib
