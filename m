From: "Ben Ford" <ben@missionctrl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove autopatchelf
Date: Fri, 03 Nov 2023 17:11:02 +0000
Message-ID: <265275.patch.f60d0c34140c@nixpkgs.nixlore.dev>
In-Reply-To: <265275@nixpkgs.nixlore.dev>
References: <265275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265275/commits/f60d0c34140c917d210e047ac98fcd3773b4b291
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/windmill/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
index 82636683c30e..fed184b32af2 100644
--- a/pkgs/servers/windmill/default.nix
+++ b/pkgs/servers/windmill/default.nix
@@ -1,7 +1,6 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
-, autoPatchelfHook
 , buildNpmPackage
 , bash
 , cmake
@@ -99,8 +98,6 @@ rustPlatform.buildRustPackage {
     };
   };
 
-  autoPatchelfIgnoreMissingDeps = true;
-
   patches = [
     ./swagger-cli.patch
     ./run.go.config.proto.patch
@@ -131,7 +128,6 @@ rustPlatform.buildRustPackage {
     makeWrapper
     swagger-cli
     cmake # for libz-ng-sys crate
-    autoPatchelfHook
   ];
 
   preBuild = ''
