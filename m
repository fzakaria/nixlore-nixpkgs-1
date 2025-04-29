From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dokieli: 0-unstable-2024-12-12 -> 0-unstable-2025-04-28
Date: Tue, 29 Apr 2025 07:46:59 +0000
Message-ID: <402757.patch.0502b9225164@nixpkgs.nixlore.dev>
In-Reply-To: <402757@nixpkgs.nixlore.dev>
References: <402757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402757/commits/0502b9225164e0a5cb1f41c8d51cea1d249ee2c6
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokieli/package.nix | 37 ++++++++++++++---------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 8794d3bc00d5..974c59d25489 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -2,46 +2,45 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
-  yarnConfigHook,
   makeWrapper,
-  yarnBuildHook,
-  yarnInstallHook,
   nodejs,
   xsel,
+  yarn-berry_4,
+  unstableGitUpdater,
 }:
 
+let
+  yarn-berry = yarn-berry_4;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokieli";
-  version = "0-unstable-2024-12-12";
+  version = "0-unstable-2025-04-28";
 
-  # Can't update newer versions currently because newer versions require yarn-berry, and it's not in nixpkgs, yet.
   src = fetchFromGitHub {
     owner = "linkeddata";
     repo = "dokieli";
-    rev = "d8dc72c81b84ec12f791892a6377a7f6ec46ed3b";
-    hash = "sha256-CzSyQVyeJVOP8NCsa7ST3atG87V1KPSBzTRi0brMFYw=";
+    rev = "eda3da244e7224ef3819be47e9bf101aceee2701";
+    hash = "sha256-jB3xomCeKfU/Dbl5s2QPLwkUiifKWRcQhgokoFwB7Ws=";
   };
 
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash =
-      if stdenv.hostPlatform.isDarwin then
-        "sha256-bw5HszcHZ60qgYgm4qfhZEYXjJAQ2DXhWU0Reqb9VpQ="
-      else
-        "sha256-rwHBDBWZe4cdTyL7lNkB4nlpd5MWzbTU6kzdLBWcq0M=";
+  passthru.updateScript = unstableGitUpdater { };
+
+  offlineCache = yarn-berry.fetchYarnBerryDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-ROGLDrLrvFRbnIDSrrklMYUa1TCf/cfgucQzG7FnSBc=";
   };
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     cp -r * $out
+    runHook postInstall
   '';
 
   nativeBuildInputs = [
     makeWrapper
-    yarnConfigHook
-    yarnBuildHook
-    yarnInstallHook
+    yarn-berry.yarnBerryConfigHook
     # Needed for executing package.json scripts
     nodejs
   ];
@@ -55,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
         ])
       }   \
       --add-flags serve                                      \
-      --chdir $out/deps/dokieli
+      --chdir $out
   '';
 
   doDist = false;
