From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] overskride: refactor
Date: Thu, 27 Mar 2025 16:14:22 +0000
Message-ID: <393766.patch.c8329b02e96f@nixpkgs.nixlore.dev>
In-Reply-To: <393766@nixpkgs.nixlore.dev>
References: <393766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393766/commits/c8329b02e96f14dbafb68434daf7f0af687987e6
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/ov/overskride/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ov/overskride/package.nix b/pkgs/by-name/ov/overskride/package.nix
index 560110010fd9..d8bd7df8e4a9 100644
--- a/pkgs/by-name/ov/overskride/package.nix
+++ b/pkgs/by-name/ov/overskride/package.nix
@@ -19,20 +19,18 @@
 }:
 let
 
-  owner = "kaii-lb";
-  name = "overskride";
   version = "0.6.2";
 
 in
 rustPlatform.buildRustPackage {
 
-  pname = name;
+  pname = "overskride";
   inherit version;
 
   src = fetchFromGitHub {
-    inherit owner;
-    repo = name;
-    rev = "v${version}";
+    owner = "kaii-lb";
+    repo = "overskride";
+    tag = "v${version}";
     hash = "sha256-eMT0wNTpW75V08rmwFtU6NkmZ4auiujzYgbcktewNcI=";
   };
 
@@ -72,15 +70,15 @@ rustPlatform.buildRustPackage {
   doCheck = false;
 
   preFixup = ''
-    glib-compile-schemas $out/share/gsettings-schemas/${name}-${version}/glib-2.0/schemas
+    glib-compile-schemas $out/share/gsettings-schemas/overskride-${version}/glib-2.0/schemas
   '';
 
   meta = {
     description = "Bluetooth and Obex client that is straight to the point, DE/WM agnostic, and beautiful";
-    homepage = "https://github.com/${owner}/${name}";
-    changelog = "https://github.com/${owner}/${name}/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/kaii-lb/overskride";
+    changelog = "https://github.com/kaii-lb/overskride/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
-    mainProgram = name;
+    mainProgram = "overskride";
     maintainers = with lib.maintainers; [ mrcjkb ];
     platforms = lib.platforms.linux;
   };
