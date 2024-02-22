From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Remove unneeded buldPhase npm commands and remove husky
Date: Thu, 22 Feb 2024 20:51:10 +0000
Message-ID: <290706.patch.f8395ea7d603@nixpkgs.nixlore.dev>
In-Reply-To: <290706@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706/commits/f8395ea7d60329b4870fc3a0615625279bd8c368
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compiler-explorer/package.nix | 44 +++++++------------
 1 file changed, 17 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/co/compiler-explorer/package.nix b/pkgs/by-name/co/compiler-explorer/package.nix
index 0f6ff210fb9a..2253c6fd1476 100644
--- a/pkgs/by-name/co/compiler-explorer/package.nix
+++ b/pkgs/by-name/co/compiler-explorer/package.nix
@@ -8,7 +8,6 @@
 , python3Full
 , rsync
 , nodejs_20
-, husky
 , typescript
 , cmake
 , coreutils
@@ -68,7 +67,7 @@ buildNpmPackage rec {
   };
   npmDepsHash = "sha256-8e8JtVeJXx1NxwYlN4SRJB2K/RJv9plnAwlRNWHWD1M=";
 
-  nativeBuildInputs = [ nodejs_20 typescript husky rsync ];
+  nativeBuildInputs = [ nodejs_20 typescript rsync ];
   dontNpmBuild = true;
   dontNpmInstall = true;
   CYPRESS_INSTALL_BINARY = 0;
@@ -101,37 +100,28 @@ buildNpmPackage rec {
     # Now install only the production dependencies in our output directory
     cd out/dist
     npm install --no-audit --ignore-scripts --production
-    #rm -rf node_modules/.cache/ node_modules/monaco-editor/
-    #find node_modules -name \*.ts -delete
-
-    # Output some magic for GH to set the branch name and release name
-
-    # Run to make sure we haven't just made something that won't work
-    node --no-warnings=ExperimentalWarning --loader ts-node/esm ./app.js --version --dist
-
     cd ../..
     rsync -av out/dist/ $out/
     rsync -av out/webpack/static/ $out/static/
-
   '';
 
 
-   installPhase = ''
-     cd $out
-     cp ${ceConfigFile} etc/config/compiler-explorer.defaults.properties
-     cp ${executionConfigFile} etc/config/execution.defaults.properties
-     cp ${cConfigFile} etc/config/c.defaults.properties
-     cp ${cppConfigFile} etc/config/c++.defaults.properties
-     cp ${rustConfigFile} etc/config/rust.defaults.properties
-     cp ${pythonConfigFile} etc/config/python.defaults.properties
-     cp ${goConfigFile} etc/config/go.defaults.properties
-
-     makeWrapper ${nodejs_20}/bin/node bin/compiler-explorer \
-         --chdir "$out" \
-         --add-flags ./app.js \
-         --add-flags "--webpackContent ./static" \
-         --set NODE_ENV production
-   '';
+  installPhase = ''
+    cd $out
+    cp ${ceConfigFile} etc/config/compiler-explorer.defaults.properties
+    cp ${executionConfigFile} etc/config/execution.defaults.properties
+    cp ${cConfigFile} etc/config/c.defaults.properties
+    cp ${cppConfigFile} etc/config/c++.defaults.properties
+    cp ${rustConfigFile} etc/config/rust.defaults.properties
+    cp ${pythonConfigFile} etc/config/python.defaults.properties
+    cp ${goConfigFile} etc/config/go.defaults.properties
+
+    makeWrapper ${nodejs_20}/bin/node bin/compiler-explorer \
+        --chdir "$out" \
+        --add-flags ./app.js \
+        --add-flags "--webpackContent ./static" \
+        --set NODE_ENV production
+  '';
 
   meta = with lib; {
     description = "Compiler Explorer Is an interactive compiler exploration website. Edit code in C, C++, Rust, python, go and compile it in real time" ;
