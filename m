From: "Martin" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] chore: disabled side-effect-cache
Date: Thu, 18 Apr 2024 10:40:11 +0000
Message-ID: <305026.patch.cfef34658abb@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/cfef34658abbc29f00b20a92a665ec726be2d9ca
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix | 5 ++++-
 pkgs/by-name/ki/kiwitalk/package.nix              | 6 +++++-
 pkgs/by-name/vi/vikunja/package.nix               | 2 +-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index 1e26f7c660ff..ba75154dec67 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     installPhase = ''
       export HOME=$(mktemp -d)
 
+      # Some packages produce platform dependent outputs. We do not want to cache those in the global store
+      pnpm config set side-effects-cache false
+
       pnpm config set package-manager-strict false
       pnpm config set store-dir $out
       pnpm install --frozen-lockfile --ignore-script --force
@@ -47,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     dontBuild = true;
     dontFixup = true;
     outputHashMode = "recursive";
-    outputHash = "sha256-GlbuAiotBISegpmbTlz9uXc84hwiD5Ei6WCdIVpu2UQ=";
+    outputHash = "sha256-hl0wuPCf7Z1ORGVunq4JOLWno4pF0Sf7ZXpUZMgpGRE=";
   };
 
   nativeBuildInputs = [ makeWrapper python3 nodePackages.pnpm nodePackages.nodejs ]
diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
index b170c5cd169e..36ef3df7a5b4 100644
--- a/pkgs/by-name/ki/kiwitalk/package.nix
+++ b/pkgs/by-name/ki/kiwitalk/package.nix
@@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
 
     installPhase = ''
       export HOME=$(mktemp -d)
+
+      # Some packages produce platform dependent outputs. We do not want to cache those in the global store
+      pnpm config set side-effects-cache false
+
       pnpm config set package-manager-strict false
       pnpm config set store-dir $out
       # This version of the package has different versions of esbuild as a dependency.
@@ -65,7 +69,7 @@ stdenv.mkDerivation rec {
     dontBuild = true;
     dontFixup = true;
     outputHashMode = "recursive";
-    outputHash = "sha256-wXpia1oXiXzGk+zpJzQq1Zee/LgZbGUaB70TGTfpZbQ=";
+    outputHash = "sha256-UOMIioLAtxuVLf0Loua+uvtCMKgsrf1BEGgygH3m1K8=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 04ed23835bfa..2de471e489e2 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -59,7 +59,7 @@ let
       dontBuild = true;
       dontFixup = true;
       outputHashMode = "recursive";
-      outputHash = "sha256-YL+ZAY3K6ESI2mApWdTQDSY8YTmKotBTV6Xe2Cm2lW8=";
+      outputHash = "sha256-Je+tBFEztdgtB/Az3XA601CskDgg04hvCYQba4ml/vs=";
     };
 
     nativeBuildInputs = [
