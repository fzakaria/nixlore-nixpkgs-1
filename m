From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whitebox-tools: cleanup
Date: Wed, 05 Jun 2024 12:24:13 +0000
Message-ID: <317431.patch.b3af51d75a51@nixpkgs.nixlore.dev>
In-Reply-To: <317431@nixpkgs.nixlore.dev>
References: <317431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317431/commits/b3af51d75a510e71f2e9d7b363711f620fc74ab1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apply nixfmt-rfc-style

(cherry picked from commit eb17962e97eaf13c322b4d1bd2773ba061de6b98)
---
 .../gis/whitebox-tools/default.nix            | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/gis/whitebox-tools/default.nix b/pkgs/applications/gis/whitebox-tools/default.nix
index 3dacb95ab7df..ecb89d2e995a 100644
--- a/pkgs/applications/gis/whitebox-tools/default.nix
+++ b/pkgs/applications/gis/whitebox-tools/default.nix
@@ -1,15 +1,16 @@
-{ lib
-, stdenv
-, cmake
-, rustPlatform
-, pkg-config
-, fetchFromGitHub
-, atk
-, gtk3
-, glib
-, openssl
-, Security
-, nix-update-script
+{
+  lib,
+  stdenv,
+  cmake,
+  rustPlatform,
+  pkg-config,
+  fetchFromGitHub,
+  atk,
+  gtk3,
+  glib,
+  openssl,
+  Security,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -39,12 +40,12 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false;
 
-  passthru.updateScript = nix-update-script {};
+  passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://jblindsay.github.io/ghrg/WhiteboxTools/index.html";
     description = "An advanced geospatial data analysis platform";
-    license = licenses.mit;
-    maintainers = [ maintainers.mpickering ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mpickering ];
   };
 }
