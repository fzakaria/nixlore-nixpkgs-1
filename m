From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] gitui: 0.26.3 -> 0.27.0
Date: Sat, 18 Jan 2025 19:15:57 +0000
Message-ID: <374868.patch.346b6c22ab35@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/346b6c22ab35f69fb6582f0b7ff66ad8b838b4ff
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/extrawurst/gitui/releases/tag/v0.27.0
Diff: https://github.com/extrawurst/gitui/compare/v0.26.3...v0.27.0
---
 pkgs/by-name/gi/gitui/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
index 3e6dd54dbe52..2a36ce429223 100644
--- a/pkgs/by-name/gi/gitui/package.nix
+++ b/pkgs/by-name/gi/gitui/package.nix
@@ -6,13 +6,14 @@
   libiconv,
   openssl,
   pkg-config,
+  cmake,
   xclip,
   darwin,
   nix-update-script,
 }:
 let
   pname = "gitui";
-  version = "0.26.3";
+  version = "0.27.0";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -21,12 +22,15 @@ rustPlatform.buildRustPackage {
     owner = "extrawurst";
     repo = "gitui";
     rev = "v${version}";
-    hash = "sha256-j3y+KjC+o9p2omf4bN8+XevwU7WqiaQ0sfPqHySD2ik=";
+    hash = "sha256-jKJ1XnF6S7clyFGN2o3bHnYpC4ckl/lNXscmf6GRLbI=";
   };
 
-  cargoHash = "sha256-vVEo0kSghOQsH3T6ZTAzN7gIUku0n7rDbKwNmOM9GZc=";
+  cargoHash = "sha256-T00TqxR2EWnDkZo3MUQhiG0oAUf1PgpkUMZLt7f4FH0=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
 
   buildInputs =
     [ openssl ]
@@ -57,9 +61,7 @@ rustPlatform.buildRustPackage {
     "--skip=keys::key_config::tests::test_symbolic_links"
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=unstable" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     changelog = "https://github.com/extrawurst/gitui/blob/v${version}/CHANGELOG.md";
