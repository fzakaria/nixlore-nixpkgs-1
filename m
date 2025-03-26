From: "Hritwik" <hritwiksinghal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] filebrowser: 2.32.0: fix package version on frontend, misc changes
Date: Wed, 26 Mar 2025 19:54:12 +0000
Message-ID: <393487.patch.72cb714db67d@nixpkgs.nixlore.dev>
In-Reply-To: <393487@nixpkgs.nixlore.dev>
References: <393487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393487/commits/72cb714db67d6294830413cab0d2e9ef87083b2f
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebrowser/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index 00e69b180731..8b5f78c90171 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -3,10 +3,9 @@
   stdenv,
   fetchFromGitHub,
   buildGo123Module,
-  buildNpmPackage,
 
   nodejs,
-  pnpm
+  pnpm,
 }:
 
 let
@@ -39,15 +38,11 @@ let
     installPhase = ''
       runHook preInstall
 
-      cd frontend/
-      
-      pnpm install --frozen-lockfile
-      pnpm run build
+      pnpm install -C frontend --frozen-lockfile
+      pnpm run -C frontend build
 
       mkdir $out
-      mv dist $out
-      
-      cd ..
+      mv frontend/dist $out
 
       runHook postInstall
     '';
@@ -66,6 +61,10 @@ buildGo123Module {
     cp -r ${frontend}/dist frontend/
   '';
 
+  ldflags = [
+    "-X github.com/filebrowser/filebrowser/v2/version.Version=v${version}"
+  ];
+
   passthru = {
     inherit frontend;
   };
