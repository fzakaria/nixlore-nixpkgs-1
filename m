From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] element-desktop: 1.11.102 -> 1.11.103
Date: Tue, 10 Jun 2025 16:26:27 +0000
Message-ID: <415625.patch.1e4be4c40336@nixpkgs.nixlore.dev>
In-Reply-To: <415625@nixpkgs.nixlore.dev>
References: <415625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415625/commits/1e4be4c403363b29e7f670e580be87d0332b80b5
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-desktop/releases/tag/v1.11.103
Full changelog: https://github.com/element-hq/element-desktop/compare/v1.11.102...v1.11.103
---
 pkgs/by-name/el/element-desktop/element-desktop-pin.nix | 4 ++--
 pkgs/by-name/el/element-desktop/package.nix             | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index 178e8c7b5ce6..a4d2d573ccc1 100644
--- a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.11.102";
+  "version" = "1.11.103";
   "hashes" = {
-    "desktopSrcHash" = "sha256-wefoN8Nk31lwJFYbBRoKfy+0n69yVg6jskqP6aTHApE=";
+    "desktopSrcHash" = "sha256-GKuIwoco8O9EjXrE7jGdfTDfWTyhozDtzrJFVH+uvaQ=";
     "desktopYarnHash" = "sha256-/Gy/sYk8EBWU07zXwPl0zsDW5ADRq1j5PH4lPFe8dxk=";
   };
 }
diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index a3683e80d6b7..65e9a611ae30 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -67,9 +67,13 @@ stdenv.mkDerivation (
     dontPatchShebangs = true;
 
     configurePhase = ''
+      runHook preConfigure
+
       mkdir -p node_modules/
       cp -r $offlineCache/node_modules/* node_modules/
       substituteInPlace package.json --replace-fail "tsx " "node node_modules/tsx/dist/cli.mjs "
+
+      runHook postConfigure
     '';
 
     buildPhase = ''
