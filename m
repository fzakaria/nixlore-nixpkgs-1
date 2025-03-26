From: "Hritwik" <hritwiksinghal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] filebrowser: 2.31.0 -> 2.32.0
Date: Wed, 26 Mar 2025 19:54:11 +0000
Message-ID: <393487.patch.f3d72a2be767@nixpkgs.nixlore.dev>
In-Reply-To: <393487@nixpkgs.nixlore.dev>
References: <393487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393487/commits/f3d72a2be767b688bb1074e3bc619bc7e4191bbd
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebrowser/package.nix | 39 ++++++++++++++++++-------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index af275fdd7531..00e69b180731 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -1,45 +1,64 @@
 {
+  lib,
+  stdenv,
+  fetchFromGitHub,
   buildGo123Module,
   buildNpmPackage,
-  fetchFromGitHub,
-  lib,
+
+  nodejs,
+  pnpm
 }:
 
 let
-  version = "2.31.0";
+  version = "2.32.0";
 
   src = fetchFromGitHub {
     owner = "filebrowser";
     repo = "filebrowser";
     rev = "v${version}";
-    hash = "sha256-zLM1fLrucIhzGdTTDu81ZnTIipK+iRnPhgfMiT1P+yg=";
+    hash = "sha256-jckwk45pIRrlzZaG3jH8aLq08L5xnrbt4OdwKNS6+nI=";
   };
 
-  frontend = buildNpmPackage rec {
+  frontend = stdenv.mkDerivation (finalAttrs: {
     pname = "filebrowser-frontend";
     inherit version src;
 
-    sourceRoot = "${src.name}/frontend";
+    nativeBuildInputs = [
+      nodejs
+      pnpm.configHook
+    ];
 
-    npmDepsHash = "sha256-5/yEMWkNPAS8/PkaHlPBGFLiJu7xK2GHYo5dYqHAfCE=";
+    pnpmRoot = "frontend";
 
-    NODE_OPTIONS = "--openssl-legacy-provider";
+    pnpmDeps = pnpm.fetchDeps {
+      inherit (finalAttrs) pname version;
+      sourceRoot = "${finalAttrs.pnpmRoot}";
+      hash = "sha256-rjV6DwLrT+52BSjV08rWKYtZBhhmJd6M+MVxd/ypZVE=";
+    };
 
     installPhase = ''
       runHook preInstall
 
+      cd frontend/
+      
+      pnpm install --frozen-lockfile
+      pnpm run build
+
       mkdir $out
       mv dist $out
+      
+      cd ..
 
       runHook postInstall
     '';
-  };
+  });
+
 in
 buildGo123Module {
   pname = "filebrowser";
   inherit version src;
 
-  vendorHash = "sha256-N5aUs8rgTYXeb0qJhPQBCa6lUDkT6lH1bh+1u4bixos=";
+  vendorHash = "sha256-Jce90mvNzjElCtEMQSSU3IQPz+WLhyEol1ktW4FG7yk=";
 
   excludedPackages = [ "tools" ];
 
