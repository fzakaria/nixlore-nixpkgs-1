From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eslint: add passthru.updateScript
Date: Sat, 05 Jul 2025 06:34:30 +0000
Message-ID: <422623.patch.a4ba29133ad7@nixpkgs.nixlore.dev>
In-Reply-To: <422623@nixpkgs.nixlore.dev>
References: <422623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422623/commits/a4ba29133ad782fdf0704c5cdd2a014c3e2efe9d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/eslint/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
index 9ffe00a2f102..c5342bd5ebe8 100644
--- a/pkgs/by-name/es/eslint/package.nix
+++ b/pkgs/by-name/es/eslint/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
   stdenv,
 }:
 buildNpmPackage rec {
@@ -30,6 +31,10 @@ buildNpmPackage rec {
   dontNpmBuild = true;
   dontNpmPrune = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--generate-lockfile" ];
+  };
+
   meta = {
     description = "Find and fix problems in your JavaScript code";
     homepage = "https://eslint.org";
