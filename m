From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json2ts: fix build on darwin; allow case insensitive import
Date: Sat, 23 Nov 2024 14:26:14 +0000
Message-ID: <358450.patch.8369a54436d3@nixpkgs.nixlore.dev>
In-Reply-To: <358450@nixpkgs.nixlore.dev>
References: <358450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358450/commits/8369a54436d3a3f5417c708705ed4076d2211f8c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 36f68a9471e1bbf4d1c1f746104b2d5ea26ccb3d)
---
 pkgs/by-name/js/json2ts/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/js/json2ts/package.nix b/pkgs/by-name/js/json2ts/package.nix
index 1518898b3de4..afd374da6e2a 100644
--- a/pkgs/by-name/js/json2ts/package.nix
+++ b/pkgs/by-name/js/json2ts/package.nix
@@ -2,6 +2,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   lib,
+  jq,
 }:
 buildNpmPackage {
   name = "json2ts";
@@ -12,8 +13,17 @@ buildNpmPackage {
     rev = "118d6a8e7a5a9397d1d390ce297f127ae674a623";
     hash = "sha256-ldAFfw3E0A0lIJyDSsshgPRPR7OmV/FncPsDhC3waT8=";
   };
+
+  nativeBuildInputs = [ jq ];
   npmDepsHash = "sha256-kLKau4SBxI9bMAd7X8/FQfCza2sYl/+0bg2LQcOQIJo=";
 
+  # forceConsistentCasingInFileNames: false is needed for typescript on darwin
+  # https://www.typescriptlang.org/tsconfig/#forceConsistentCasingInFileNames
+  postConfigure = ''
+    jq '.compilerOptions.forceConsistentCasingInFileNames = false' tsconfig.json > temp.json
+    mv temp.json tsconfig.json
+  '';
+
   meta = with lib; {
     mainProgram = "json2ts";
     description = "Compile JSON Schema to TypeScript type declarations";
