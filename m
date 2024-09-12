From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] louvre: add update script
Date: Thu, 12 Sep 2024 04:35:48 +0000
Message-ID: <341292.patch.dce85e24f877@nixpkgs.nixlore.dev>
In-Reply-To: <341292@nixpkgs.nixlore.dev>
References: <341292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341292/commits/dce85e24f87730c6400486bd5c78f435634e04e9
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cleanup
---
 pkgs/by-name/lo/louvre/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/louvre/package.nix b/pkgs/by-name/lo/louvre/package.nix
index 28e0c17d2d23..1852a7dc3990 100644
--- a/pkgs/by-name/lo/louvre/package.nix
+++ b/pkgs/by-name/lo/louvre/package.nix
@@ -19,19 +19,20 @@
 , udev
 , wayland
 , xorgproto
+, nix-update-script
 }:
-stdenv.mkDerivation (self: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "louvre";
   version = "2.9.0-1";
 
   src = fetchFromGitHub {
     owner = "CuarzoSoftware";
     repo = "Louvre";
-    rev = "v${self.version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-0M1Hl5kF8r4iFflkGBb9CWqwzauSZPVKSRNWZKFZC4U=";
   };
 
-  sourceRoot = "${self.src.name}/src";
+  sourceRoot = "${finalAttrs.src.name}/src";
 
   postPatch = ''
     substituteInPlace examples/meson.build \
@@ -64,6 +65,10 @@ stdenv.mkDerivation (self: {
 
   outputs = [ "out" "dev" ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "C++ library for building Wayland compositors";
     homepage = "https://github.com/CuarzoSoftware/Louvre";
