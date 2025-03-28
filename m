From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] adminer: 5.0.5 -> 5.1.0
Date: Fri, 28 Mar 2025 16:54:31 +0000
Message-ID: <394046.patch.092322401f89@nixpkgs.nixlore.dev>
In-Reply-To: <394046@nixpkgs.nixlore.dev>
References: <394046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394046/commits/092322401f89e93a1b9e3e9e4e224a8bdb89d407
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vrana/adminer/compare/v5.0.5...v5.1.0

Patch JSON file to silence warning about missing version in JSON file.

Fix nix formatting.
---
 pkgs/by-name/ad/adminer/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
index 5b6f94424f6f..a79844ab0a18 100644
--- a/pkgs/by-name/ad/adminer/package.nix
+++ b/pkgs/by-name/ad/adminer/package.nix
@@ -8,13 +8,13 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.0.5";
+  version = "5.1.0";
   pname = "adminer";
 
   # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
   src = fetchurl {
     url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
-    hash = "sha256-7VAy9bE9dUZpkKtRMUa/boA6NlfZ7tBT/2x1POtazoM=";
+    hash = "sha256-SLu7NJoCkfEL9WhYQSHEx5QZmD6cjkBXpwEnp7d6Elo=";
   };
 
   nativeBuildInputs = [
@@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
     unzip
   ];
 
+  # Patch composer.json by inserting a "version" field using the derivation’s version.
+  patchPhase = ''
+    sed -i '1a\  "version": "'${finalAttrs.version}'",' composer.json
+  '';
+
   buildPhase = ''
     runHook preBuild
 
