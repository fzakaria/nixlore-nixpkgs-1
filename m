From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corepack: refactor
Date: Sat, 28 Oct 2023 13:56:35 +0000
Message-ID: <263972.patch.b68332f760b2@nixpkgs.nixlore.dev>
In-Reply-To: <263972@nixpkgs.nixlore.dev>
References: <263972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263972/commits/b68332f760b2bb91b87f8ecf54b9c993e9a8ea26
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use upstream distributed build
---
 pkgs/by-name/co/corepack/package.nix     | 34 ++++++++++++++++++++++++
 pkgs/development/web/nodejs/corepack.nix | 26 ------------------
 pkgs/top-level/all-packages.nix          |  5 ----
 3 files changed, 34 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/co/corepack/package.nix
 delete mode 100644 pkgs/development/web/nodejs/corepack.nix

diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
new file mode 100644
index 000000000000..3a56040f7021
--- /dev/null
+++ b/pkgs/by-name/co/corepack/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenvNoCC, fetchurl, nodejs-slim }:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "corepack";
+  version = "0.22.0";
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/corepack/-/corepack-${finalAttrs.version}.tgz";
+    hash = "sha256-sQJluWw7yyIjII64DcXrbO1lhXBy07qv09VBZhuPwHs=";
+  };
+
+  buildInputs = [ nodejs-slim ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin/ $out/lib/node_modules/corepack/
+    mv package.json dist $out/lib/node_modules/corepack/
+    for f in $out/lib/node_modules/corepack/dist/*.js; do
+      ln -s $f $out/bin/$(basename $f .js)
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Package acting as bridge between Node projects and their package managers";
+    homepage = "https://github.com/nodejs/corepack";
+    changelog = "https://github.com/nodejs/corepack/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wmertens ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/development/web/nodejs/corepack.nix b/pkgs/development/web/nodejs/corepack.nix
deleted file mode 100644
index c83d3f1645fc..000000000000
--- a/pkgs/development/web/nodejs/corepack.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, nodejs }:
-
-stdenv.mkDerivation {
-  pname = "corepack-nodejs";
-  inherit (nodejs) version;
-
-  nativeBuildInputs = [ nodejs ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    corepack enable --install-directory $out/bin
-    # Enabling npm caused some crashes - leaving out for now
-    # corepack enable --install-directory $out/bin npm
-  '';
-
-  meta = {
-    description = "Wrappers for npm, pnpm and Yarn via Node.js Corepack";
-    homepage = "https://nodejs.org/api/corepack.html";
-    changelog = "https://github.com/nodejs/node/releases/tag/v${nodejs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ wmertens ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5c6a660b866..74f033f9e8be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10284,7 +10284,6 @@ with pkgs;
 
   nodejs = hiPrio nodejs_18;
   nodejs-slim = nodejs-slim_18;
-  corepack = hiPrio corepack_18;
 
   nodejs_14 = callPackage ../development/web/nodejs/v14.nix { openssl = openssl_1_1; };
   nodejs-slim_14 = callPackage ../development/web/nodejs/v14.nix {
@@ -10297,20 +10296,16 @@ with pkgs;
 
   nodejs_18 = callPackage ../development/web/nodejs/v18.nix { };
   nodejs-slim_18 = callPackage ../development/web/nodejs/v18.nix { enableNpm = false; };
-  corepack_18 = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_18; });
 
   nodejs_20 = callPackage ../development/web/nodejs/v20.nix { };
   nodejs-slim_20 = callPackage ../development/web/nodejs/v20.nix { enableNpm = false; };
-  corepack_20 = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_20; });
 
   nodejs_21 = callPackage ../development/web/nodejs/v21.nix { };
   nodejs-slim_21 = callPackage ../development/web/nodejs/v21.nix { enableNpm = false; };
-  corepack_21 = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_21; });
 
   # Update this when adding the newest nodejs major version!
   nodejs_latest = nodejs_21;
   nodejs-slim_latest = nodejs-slim_21;
-  corepack_latest = hiPrio corepack_21;
 
   buildNpmPackage = callPackage ../build-support/node/build-npm-package { };
 
