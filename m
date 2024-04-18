From: "Martin" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] chore: remove arch specific hashes
Date: Thu, 18 Apr 2024 10:40:09 +0000
Message-ID: <305026.patch.9dc23eb2edb5@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/9dc23eb2edb5b6f084b8547eefef2906a97075e5
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix |  9 ++-------
 pkgs/by-name/ki/kiwitalk/package.nix              | 10 ++--------
 pkgs/by-name/vi/vikunja/package.nix               |  7 ++-----
 3 files changed, 6 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index 6c1a27343403..1e26f7c660ff 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       pnpm config set package-manager-strict false
       pnpm config set store-dir $out
-      pnpm install --frozen-lockfile --ignore-script
+      pnpm install --frozen-lockfile --ignore-script --force
 
       rm -rf $out/v3/tmp
       for f in $(find $out -name "*.json"); do
@@ -47,12 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     dontBuild = true;
     dontFixup = true;
     outputHashMode = "recursive";
-    outputHash = {
-      x86_64-linux = "sha256-GlbuAiotBISegpmbTlz9uXc84hwiD5Ei6WCdIVpu2UQ=";
-      aarch64-linux = "sha256-MZzuqGhmxbDOCMzBP9jHOPrHk6ENusvyX7iDyaq+lD4=";
-      x86_64-darwin = "sha256-3O/YDZNQ7mTvDF6hRKPekQifOjUBLc4pYYn1WJdtPP4=";
-      aarch64-darwin = "sha256-NwTIUxTmB637Ibr6Zuwu3ah3fFtZqfc9usf0I+CAORU=";
-    }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+    outputHash = "sha256-GlbuAiotBISegpmbTlz9uXc84hwiD5Ei6WCdIVpu2UQ=";
   };
 
   nativeBuildInputs = [ makeWrapper python3 nodePackages.pnpm nodePackages.nodejs ]
diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
index 443a7d842817..4ba18b7f1ded 100644
--- a/pkgs/by-name/ki/kiwitalk/package.nix
+++ b/pkgs/by-name/ki/kiwitalk/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
       # This version of the package has different versions of esbuild as a dependency.
       # You can use the command below to get esbuild binaries for a specific platform and calculate hashes for that platforms. (linux, darwin for os, and x86, arm64, ia32 for cpu)
       # cat package.json | jq '.pnpm.supportedArchitectures += { "os": ["linux"], "cpu": ["arm64"] }' | sponge package.json
-      pnpm install --frozen-lockfile --ignore-script
+      pnpm install --frozen-lockfile --ignore-script --force
 
       # Remove timestamp and sort the json files.
       rm -rf $out/v3/tmp
@@ -65,13 +65,7 @@ stdenv.mkDerivation rec {
     dontBuild = true;
     dontFixup = true;
     outputHashMode = "recursive";
-    outputHash = {
-      x86_64-linux = "sha256-wXpia1oXiXzGk+zpJzQq1Zee/LgZbGUaB70TGTfpZbQ=";
-      aarch64-linux = "sha256-wmn0AiVpP6WwQcodlzCdj8O16536Sve/nzEGtLqlzlI=";
-      i686-linux = lib.fakeHash;
-      x86_64-darwin = "sha256-bXtfd41doSi9EV+7swlwqUl1N/aAL2fM4CBHStCP+lI=";
-      aarch64-darwin = "sha256-VQg/2daHKSJpdN0KmtxcqExua6yfHaeK+srIJ12eXjA=";
-    }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+    outputHash = "sha256-wXpia1oXiXzGk+zpJzQq1Zee/LgZbGUaB70TGTfpZbQ=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index c5c88e526979..04ed23835bfa 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -47,7 +47,7 @@ let
 
         pnpm config set package-manager-strict false
         pnpm config set store-dir $out
-        pnpm install --frozen-lockfile --ignore-script
+        pnpm install --frozen-lockfile --ignore-script --force
 
         rm -rf $out/v3/tmp
         for f in $(find $out -name "*.json"); do
@@ -59,10 +59,7 @@ let
       dontBuild = true;
       dontFixup = true;
       outputHashMode = "recursive";
-      outputHash = {
-        x86_64-linux = "sha256-YL+ZAY3K6ESI2mApWdTQDSY8YTmKotBTV6Xe2Cm2lW8=";
-        aarch64-linux = lib.fakeHash;
-      }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+      outputHash = "sha256-YL+ZAY3K6ESI2mApWdTQDSY8YTmKotBTV6Xe2Cm2lW8=";
     };
 
     nativeBuildInputs = [
