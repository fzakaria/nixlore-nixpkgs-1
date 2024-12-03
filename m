From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] materialize: add nix-update-script
Date: Tue, 03 Dec 2024 18:05:00 +0000
Message-ID: <361500.patch.017d36cb17ff@nixpkgs.nixlore.dev>
In-Reply-To: <361500@nixpkgs.nixlore.dev>
References: <361500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361500/commits/017d36cb17ffbe882cd32447144287359c99b4f9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialize/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/materialize/package.nix b/pkgs/by-name/ma/materialize/package.nix
index 7c3d52ae62bb..4847c3dff08d 100644
--- a/pkgs/by-name/ma/materialize/package.nix
+++ b/pkgs/by-name/ma/materialize/package.nix
@@ -19,6 +19,7 @@
   darwinMinVersionHook,
 
   versionCheckHook,
+  nix-update-script,
 }:
 
 let
@@ -177,6 +178,10 @@ rustPlatform.buildRustPackage rec {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://materialize.com";
     description = "Streaming SQL materialized view engine for real-time applications";
