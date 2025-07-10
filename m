From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: switch to finalAttrs pattern
Date: Thu, 10 Jul 2025 09:24:32 +0000
Message-ID: <423999.patch.5363209baf2a@nixpkgs.nixlore.dev>
In-Reply-To: <423999@nixpkgs.nixlore.dev>
References: <423999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423999/commits/5363209baf2acf5840171a791dabc68a9331766c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4291def18088ac9bd6fe7520392ac0cb57749f8d)
---
 pkgs/by-name/pe/peertube/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
index af3bbedf6832..1a18d6c31ce4 100644
--- a/pkgs/by-name/pe/peertube/package.nix
+++ b/pkgs/by-name/pe/peertube/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  callPackage,
   fetchurl,
   fetchFromGitHub,
   fetchYarnDeps,
@@ -46,34 +45,34 @@ let
     inherit (bcryptAttrs) hash;
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "peertube";
   version = "7.2.1";
 
   src = fetchFromGitHub {
     owner = "Chocobozzz";
     repo = "PeerTube";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-I53LCCtB8iNGuABgvhRjUfxocasXCv4TV7jXtHVpMnU=";
   };
 
   yarnOfflineCacheServer = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-PMU6ZMcT+9Z3Y6+085e3hRnvs4Xii5FIkkOPvsltfMY=";
   };
 
   yarnOfflineCacheClient = fetchYarnDeps {
-    yarnLock = "${src}/client/yarn.lock";
+    yarnLock = "${finalAttrs.src}/client/yarn.lock";
     hash = "sha256-AWUnxC/cwtKCa70MKmHeOr6ussMYyQ5awQAnWYzCA1s=";
   };
 
   yarnOfflineCacheAppsCli = fetchYarnDeps {
-    yarnLock = "${src}/apps/peertube-cli/yarn.lock";
+    yarnLock = "${finalAttrs.src}/apps/peertube-cli/yarn.lock";
     hash = "sha256-lcWtZGE/6XGm8KXmzSowCHAb/vGwBoqkwk32Ru3mMYU=";
   };
 
   yarnOfflineCacheAppsRunner = fetchYarnDeps {
-    yarnLock = "${src}/apps/peertube-runner/yarn.lock";
+    yarnLock = "${finalAttrs.src}/apps/peertube-runner/yarn.lock";
     hash = "sha256-t7H0VNLM48sTfctD9V2CFdi/0JRETu5cj/dBy6aNFW8=";
   };
 
@@ -230,4 +229,4 @@ stdenv.mkDerivation rec {
       stevenroose
     ];
   };
-}
+})
