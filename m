From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] dotnetCorePackages.dotnet_{8..10}.vmr: improve error handling in fetch-deps
Date: Wed, 11 Jun 2025 21:13:54 +0000
Message-ID: <415968.patch.812074ec6c0a@nixpkgs.nixlore.dev>
In-Reply-To: <415968@nixpkgs.nixlore.dev>
References: <415968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415968/commits/812074ec6c0a68b6349a02ffbc20682374f3edc2
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/stage0.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/stage0.nix b/pkgs/development/compilers/dotnet/stage0.nix
index 841b81f0544b..443454b517bc 100644
--- a/pkgs/development/compilers/dotnet/stage0.nix
+++ b/pkgs/development/compilers/dotnet/stage0.nix
@@ -152,13 +152,18 @@ let
                 configurePhase ''${preBuildPhases[*]:-} buildPhase checkPhase" \
                 genericBuild
 
+              # intentionally after calling stdenv
+              set -Eeuo pipefail
+              shopt -s nullglob
+
               depsFiles=(./src/*/deps.json)
 
-              jq . $(nix-build ${toString ./combine-deps.nix} \
+              combined=$(nix-build ${toString ./combine-deps.nix} \
                 --arg list "[ ''${depsFiles[*]} ]" \
                 --argstr baseRid ${targetRid} \
-                --arg otherRids '${lib.generators.toPretty { multiline = false; } otherRids}' \
-                ) > deps.json
+                --arg otherRids '${lib.generators.toPretty { multiline = false; } otherRids}')
+
+              jq . "$combined" > deps.json
 
               mv deps.json "${toString prebuiltPackages.sourceFile}"
               EOF
