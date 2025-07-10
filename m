From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] action-validator: 0.6.0-unstable-2025-02-16 -> 0.7.1
Date: Thu, 10 Jul 2025 06:18:38 +0000
Message-ID: <423957.patch.313baaada1eb@nixpkgs.nixlore.dev>
In-Reply-To: <423957@nixpkgs.nixlore.dev>
References: <423957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423957/commits/313baaada1eb9226ec1a5dd3cdb5dea45f513300
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mpalmer/action-validator/compare/2f8be1d2066eb3687496a156d00b4f1b3ea7b028...v0.7.1
---
 pkgs/by-name/ac/action-validator/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ac/action-validator/package.nix b/pkgs/by-name/ac/action-validator/package.nix
index 9e686d16a40c..01848555df5d 100644
--- a/pkgs/by-name/ac/action-validator/package.nix
+++ b/pkgs/by-name/ac/action-validator/package.nix
@@ -2,27 +2,24 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "action-validator";
-  version = "0.6.0-unstable-2025-02-16";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "mpalmer";
     repo = "action-validator";
-    rev = "2f8be1d2066eb3687496a156d00b4f1b3ea7b028";
-    hash = "sha256-QDnikgAfkrvn7/vnmgTQ5J8Ro2HZ6SVkp9cPUYgejqM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pqWowcc/3NHtVcNDZ+4opgtwttcKdUVoi4qkv56JvY4=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-FuJ5NzeZhfN312wK5Q1DgIXUAN6hqxu/1BhGqasbdS8=";
+  cargoHash = "sha256-w6qC4gJ06TfoQl2WD8lgOxSxUWyG6Z8ma9mUvvYlkTU=";
 
-  passthru.updateScript = unstableGitUpdater {
-    tagPrefix = "v";
-    branch = "main";
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Tool to validate GitHub Action and Workflow YAML files";
@@ -31,4 +28,4 @@ rustPlatform.buildRustPackage {
     mainProgram = "action-validator";
     maintainers = with lib.maintainers; [ thiagokokada ];
   };
-}
+})
