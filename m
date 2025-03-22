From: "Alain Lehmann" <alain.lehmann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eslint: avoid dev dependencies to reduce closure size
Date: Sat, 22 Mar 2025 15:39:57 +0000
Message-ID: <392126.patch.6ff9fa979905@nixpkgs.nixlore.dev>
In-Reply-To: <392126@nixpkgs.nixlore.dev>
References: <392126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392126/commits/6ff9fa979905a7f120c3ac01465adf2820b46ae3
X-GitHub-Login: ciderale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Omitting npm dev dependencies reduces eslint closure size significantly.
This is helpful when using eslint in build pipelines. Following numbers
from `nix path-info --size --closure-size --human-readable` on
aarch64-darwin.

size of:    eslint    closure  remark:
before:  438.3 MiB    2.7 GiB  (includes apple-sdk, compiler, etc.)
after:    10.6 MiB  202.1 MiB  (npmInstallFlags --omit=dev)
---
 pkgs/by-name/es/eslint/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
index efa2ae05cc2e..14267e6c1aaa 100644
--- a/pkgs/by-name/es/eslint/package.nix
+++ b/pkgs/by-name/es/eslint/package.nix
@@ -31,15 +31,11 @@ buildNpmPackage' rec {
   '';
 
   npmDepsHash = "sha256-F3EUANBvniczR7QxNfo1LlksYPxXt16uqJDFzN6u64Y=";
+  npmInstallFlags = [ "--omit=dev" ];
 
   dontNpmBuild = true;
   dontNpmPrune = true;
 
-  postFixup = ''
-    # Remove broken symlink
-    rm $out/lib/node_modules/eslint/node_modules/eslint-config-eslint
-  '';
-
   meta = {
     description = "Find and fix problems in your JavaScript code";
     homepage = "https://eslint.org";
