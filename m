From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] overskride: cleanup
Date: Thu, 27 Mar 2025 16:14:23 +0000
Message-ID: <393766.patch.4fa835e958b7@nixpkgs.nixlore.dev>
In-Reply-To: <393766@nixpkgs.nixlore.dev>
References: <393766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393766/commits/4fa835e958b71597185b8fa311c2a07fb4eb38fb
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better to use the finalAttrs pattern now that Rust builder has support, just for overridablity's sake

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/ov/overskride/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ov/overskride/package.nix b/pkgs/by-name/ov/overskride/package.nix
index d8bd7df8e4a9..54a670422bbe 100644
--- a/pkgs/by-name/ov/overskride/package.nix
+++ b/pkgs/by-name/ov/overskride/package.nix
@@ -17,20 +17,14 @@
   bluez,
   libpulseaudio,
 }:
-let
-
-  version = "0.6.2";
-
-in
-rustPlatform.buildRustPackage {
-
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "overskride";
-  inherit version;
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "kaii-lb";
     repo = "overskride";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-eMT0wNTpW75V08rmwFtU6NkmZ4auiujzYgbcktewNcI=";
   };
 
@@ -70,17 +64,16 @@ rustPlatform.buildRustPackage {
   doCheck = false;
 
   preFixup = ''
-    glib-compile-schemas $out/share/gsettings-schemas/overskride-${version}/glib-2.0/schemas
+    glib-compile-schemas $out/share/gsettings-schemas/overskride-${finalAttrs.version}/glib-2.0/schemas
   '';
 
   meta = {
     description = "Bluetooth and Obex client that is straight to the point, DE/WM agnostic, and beautiful";
     homepage = "https://github.com/kaii-lb/overskride";
-    changelog = "https://github.com/kaii-lb/overskride/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/kaii-lb/overskride/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     mainProgram = "overskride";
     maintainers = with lib.maintainers; [ mrcjkb ];
     platforms = lib.platforms.linux;
   };
-
-}
+})
