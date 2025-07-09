From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] stash changes
Date: Wed, 09 Jul 2025 06:43:01 +0000
Message-ID: <423710.patch.3ce38808b980@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/3ce38808b9805b46d96c2b122d20811cc135b935
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 33 ++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index fa3907100e56..4a636a17e449 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -8,9 +8,13 @@
   buildNpmPackage,
 
   ## Needed for Executing package.json scripts
-  nodejs_22,
-  python3,
-  electron_36,
+  # nodejs_22,
+  # node-gyp,
+  # python3,
+  # electron_36,
+
+  # https://nixos.org/manual/nixpkgs/stable/#validatepkgconfig
+  validatePkgConfig,
 
   ## Needed for Compiling the native modules
   pkg-config,
@@ -20,7 +24,7 @@
 }:
 
 let
-  nodejs = nodejs_22;
+  # nodejs = nodejs_22;
 
   nodeHeaders = fetchurl {
     # url = "https://www.electronjs.org/headers/v30.1.2/node-v30.1.2-headers.tar.gz";
@@ -60,19 +64,34 @@ buildNpmPackage (finalAttrs: {
 
   npmBuildScript = "build:electron";
 
+  # preBuild =
+  #   # preBuild
+  #   ''
+  #     # Fix for:  gyp: buildcheck.gypi not found
+  #     pushd ./node_modules/cpu-features
+  #     node buildcheck.js > buildcheck.gypi
+  #     popd
+  #   '';
+
   nativeBuildInputs = [
     ## Needed for Executing package.json scripts
     # nodejs
     # (python3.withPackages (ps: [ ps.distutils ]))
 
     # finalAttrs.node-gyp
-    node-gyp
+    # node-gyp
+    validatePkgConfig
 
     ## Needed for Compiling the native modules
     pkg-config
     libsecret
-    libxkbfile
-    libX11
+    libxkbfile.dev
+    libX11.dev
+  ];
+
+  buildInput = [
+    libX11.dev
+    libxkbfile.dev
   ];
 
   # [Long] Description summarised manually from following 3 pages:
