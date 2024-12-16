From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gamescope: update shader source The owner (`Joshua-Ashton`) has migrated to `misyltoad`
Date: Mon, 16 Dec 2024 21:49:33 +0000
Message-ID: <365703.patch.df8f977f5b32@nixpkgs.nixlore.dev>
In-Reply-To: <365703@nixpkgs.nixlore.dev>
References: <365703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365703/commits/df8f977f5b323c644528950e9484ac781e4c7fc6
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamescope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 6755e603163f..5a37da55a92f 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -39,8 +39,8 @@
   enableWsi ? true,
 }:
 let
-  joshShaders = fetchFromGitHub {
-    owner = "Joshua-Ashton";
+  frogShaders = fetchFromGitHub {
+    owner = "misyltoad";
     repo = "GamescopeShaders";
     rev = "v0.1";
     hash = "sha256-gR1AeAHV/Kn4ntiEDUSPxASLMFusV6hgSGrTbMCBUZA=";
@@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Install ReShade shaders
     mkdir -p $out/share/gamescope/reshade
-    cp -r ${joshShaders}/* $out/share/gamescope/reshade/
+    cp -r ${frogShaders}/* $out/share/gamescope/reshade/
   '';
 
   passthru.updateScript = nix-update-script { };
