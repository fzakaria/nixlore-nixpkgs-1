From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wandb: 0.19.5 -> 0.19.6
Date: Fri, 07 Feb 2025 23:22:14 +0000
Message-ID: <380225.patch.e87f642cb989@nixpkgs.nixlore.dev>
In-Reply-To: <380225@nixpkgs.nixlore.dev>
References: <380225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380225/commits/e87f642cb989f82f21582819705a9259c0b5d658
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/refs/tags/v0.19.5...v0.19.6

Changelog: https://github.com/wandb/wandb/raw/v0.19.6/CHANGELOG.md
---
 pkgs/development/python-modules/wandb/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index ef7ac2817471..9636de89d64a 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -10,7 +10,6 @@
 
   ## gpu-stats
   rustPlatform,
-  darwin,
 
   ## wandb
   buildPythonPackage,
@@ -72,15 +71,16 @@
   tenacity,
   torch,
   tqdm,
+  writableTmpDirAsHomeHook,
 }:
 
 let
-  version = "0.19.5";
+  version = "0.19.6";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-NkwXHogHBsDdaWdATWujdvnSr0oXp3RbWq5hQX53WR8=";
+    hash = "sha256-snyr0IlE4otk1ctWUrJEFAmHYsXe+k6qULCaO3aW0e4=";
   };
 
   gpu-stats = rustPlatform.buildRustPackage {
@@ -236,12 +236,9 @@ buildPythonPackage rec {
     tenacity
     torch
     tqdm
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # test_matplotlib_image_with_multiple_axes may take >60s
   pytestFlagsArray = [
     "--timeout=1024"
