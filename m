From: "Martin" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] fix: ignore pnpm version mismatch
Date: Thu, 18 Apr 2024 10:40:00 +0000
Message-ID: <305026.patch.29e48f1b29db@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/29e48f1b29dbe5db0571ddd39258656a0298159d
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix | 2 +-
 pkgs/applications/networking/geph/default.nix     | 2 +-
 pkgs/by-name/ki/kiwitalk/package.nix              | 2 +-
 pkgs/by-name/po/pot/package.nix                   | 2 +-
 pkgs/by-name/ve/vesktop/package.nix               | 2 +-
 pkgs/by-name/vi/vikunja/package.nix               | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index c56e2ba4c48f..a9a433e9960d 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       export HOME=$(mktemp -d)
 
       pnpm config set store-dir $out
-      pnpm install --frozen-lockfile --ignore-script
+      pnpm install --frozen-lockfile --ignore-script --config.package-manager-strict=false
 
       rm -rf $out/v3/tmp
       for f in $(find $out -name "*.json"); do
diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
index 68cf0d61dacc..9ebeea13f5dc 100644
--- a/pkgs/applications/networking/geph/default.nix
+++ b/pkgs/applications/networking/geph/default.nix
@@ -76,7 +76,7 @@ in
       installPhase = ''
         export HOME=$(mktemp -d)
         pnpm config set store-dir $out
-        pnpm install --ignore-scripts
+        pnpm install --ignore-scripts --config.package-manager-strict=false
 
         # Remove timestamp and sort the json files
         rm -rf $out/v3/tmp
diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
index 2a581feb2684..6f9178164f59 100644
--- a/pkgs/by-name/ki/kiwitalk/package.nix
+++ b/pkgs/by-name/ki/kiwitalk/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
       # This version of the package has different versions of esbuild as a dependency.
       # You can use the command below to get esbuild binaries for a specific platform and calculate hashes for that platforms. (linux, darwin for os, and x86, arm64, ia32 for cpu)
       # cat package.json | jq '.pnpm.supportedArchitectures += { "os": ["linux"], "cpu": ["arm64"] }' | sponge package.json
-      pnpm install --frozen-lockfile --ignore-script
+      pnpm install --frozen-lockfile --ignore-script --config.package-manager-strict=false
 
       # Remove timestamp and sort the json files.
       rm -rf $out/v3/tmp
diff --git a/pkgs/by-name/po/pot/package.nix b/pkgs/by-name/po/pot/package.nix
index aac04e5a0bcc..5295ed71f92f 100644
--- a/pkgs/by-name/po/pot/package.nix
+++ b/pkgs/by-name/po/pot/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
       pnpm config set store-dir $out
       # use --ignore-script and --no-optional to avoid downloading binaries
       # use --frozen-lockfile to avoid checking git deps
-      pnpm install --frozen-lockfile --no-optional --ignore-script
+      pnpm install --frozen-lockfile --no-optional --ignore-script --config.package-manager-strict=false
 
       # Remove timestamp and sort the json files
       rm -rf $out/v3/tmp
diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 17fb994f2ba4..a71ec2694b25 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
         export HOME=$(mktemp -d)
 
         pnpm config set store-dir $out
-        pnpm install --frozen-lockfile --ignore-script
+        pnpm install --frozen-lockfile --ignore-script --config.package-manager-strict=false
 
         rm -rf $out/v3/tmp
         for f in $(find $out -name "*.json"); do
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index cc9891f3ccd1..5e01dc3c5d3d 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -46,7 +46,7 @@ let
         export HOME=$(mktemp -d)
 
         pnpm config set store-dir $out
-        pnpm install --frozen-lockfile --ignore-script
+        pnpm install --frozen-lockfile --ignore-script --config.package-manager-strict=false
 
         rm -rf $out/v3/tmp
         for f in $(find $out -name "*.json"); do
