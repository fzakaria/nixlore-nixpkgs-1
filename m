From: "xosnrdev" <successxodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] cargonode: nixfmt
Date: Wed, 04 Dec 2024 02:15:22 +0000
Message-ID: <361628.patch.284d5e77d5fe@nixpkgs.nixlore.dev>
In-Reply-To: <361628@nixpkgs.nixlore.dev>
References: <361628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361628/commits/284d5e77d5fe86643a34f3cf3de388b4f3e204f9
X-GitHub-Login: xosnrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix formatting of package.nix using nixfmt.
---
 pkgs/by-name/ca/cargonode/package.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
index a32ae4e358a5..acdd7c11e670 100644
--- a/pkgs/by-name/ca/cargonode/package.nix
+++ b/pkgs/by-name/ca/cargonode/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, bzip2
-, git
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  bzip2,
+  git,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,20 +20,19 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-v+Fs2VJrpnIOk9nPRanYYChlR7WOfkXF1kbYOKjOUYc=";
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
-  nativeCheckInputs = [
-    git
-  ];
+  nativeCheckInputs = [ git ];
 
   meta = with lib; {
     description = "Unified tooling for Node.js";
     mainProgram = "cargonode";
     homepage = "https://github.com/xosnrdev/cargonode";
     changelog = "https://github.com/xosnrdev/cargonode/blob/${version}/CHANGELOG.md";
-    license = with licenses; [ asl20 /* or */ mit ];
+    license = with licenses; [
+      asl20 # or
+      mit
+    ];
     maintainers = with maintainers; [ xosnrdev ];
   };
 }
