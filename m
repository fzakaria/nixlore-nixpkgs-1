From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamescope: fix cross compilation
Date: Fri, 29 Nov 2024 16:59:05 +0000
Message-ID: <360164.patch.93b806da897a@nixpkgs.nixlore.dev>
In-Reply-To: <360164@nixpkgs.nixlore.dev>
References: <360164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360164/commits/93b806da897ac4d96e01efbdb3ee6fa7929afaf9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamescope/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 0bbd15f9d071..e382b50ea875 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -33,7 +33,6 @@
 , lib
 , makeBinaryWrapper
 , nix-update-script
-, writeShellScriptBin
 , enableExecutable ? true
 , enableWsi ? true
 }:
@@ -101,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
 
     # calls git describe to encode its own version into the build
-    (writeShellScriptBin "git" "echo ${finalAttrs.version}")
+    (buildPackages.writeShellScriptBin "git" "echo ${finalAttrs.version}")
   ] ++ lib.optionals enableExecutable [
     makeBinaryWrapper
     glslang
