From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] fetch-yarn-deps: format with nixfmt (RFC166)
Date: Fri, 07 Jun 2024 13:37:18 +0000
Message-ID: <318015.patch.1151b39c246c@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015/commits/1151b39c246cdf3c3f780a695b89a5d2528bf4a5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-yarn-deps/default.nix          | 140 ++++++++++++------
 1 file changed, 95 insertions(+), 45 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 4ef74c0cab88..433dc17a75e3 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -1,4 +1,16 @@
-{ stdenv, lib, makeWrapper, coreutils, nix-prefetch-git, fetchurl, nodejs-slim, prefetch-yarn-deps, cacert, callPackage, nix }:
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  coreutils,
+  nix-prefetch-git,
+  fetchurl,
+  nodejs-slim,
+  prefetch-yarn-deps,
+  cacert,
+  callPackage,
+  nix,
+}:
 
 let
   yarnpkg-lockfile-tar = fetchurl {
@@ -6,9 +18,9 @@ let
     hash = "sha512-GpSwvyXOcOOlV70vbnzjj4fW5xW/FdUF6nQEt1ENy7m4ZCczi1+/buVUPAqmGfqznsORNFzUMjctTIp8a9tuCQ==";
   };
 
-  tests = callPackage ./tests {};
-
-in {
+  tests = callPackage ./tests { };
+in
+{
   prefetch-yarn-deps = stdenv.mkDerivation {
     name = "prefetch-yarn-deps";
 
@@ -30,12 +42,20 @@ in {
 
       patchShebangs $out/libexec
       makeWrapper $out/libexec/index.js $out/bin/prefetch-yarn-deps \
-        --prefix PATH : ${lib.makeBinPath [ coreutils nix-prefetch-git nix ]}
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            nix-prefetch-git
+            nix
+          ]
+        }
 
       runHook postInstall
     '';
 
-    passthru = { inherit tests; };
+    passthru = {
+      inherit tests;
+    };
   };
 
   fixup-yarn-lock = stdenv.mkDerivation {
@@ -63,45 +83,75 @@ in {
       runHook postInstall
     '';
 
-    passthru = { inherit tests; };
+    passthru = {
+      inherit tests;
+    };
   };
 
-  fetchYarnDeps = let
-    f = {
-      name ? "offline",
-      src ? null,
-      hash ? "",
-      sha256 ? "",
-      ...
-    }@args: let
-      hash_ =
-        if hash != "" then { outputHashAlgo = null; outputHash = hash; }
-        else if sha256 != "" then { outputHashAlgo = "sha256"; outputHash = sha256; }
-        else { outputHashAlgo = "sha256"; outputHash = lib.fakeSha256; };
-    in stdenv.mkDerivation ({
-      inherit name;
-
-      dontUnpack = src == null;
-      dontInstall = true;
-
-      nativeBuildInputs = [ prefetch-yarn-deps cacert ];
-      GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-      NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
-      buildPhase = ''
-        runHook preBuild
-
-        yarnLock=''${yarnLock:=$PWD/yarn.lock}
-        mkdir -p $out
-        (cd $out; prefetch-yarn-deps --verbose --builder $yarnLock)
-
-        runHook postBuild
-      '';
-
-      outputHashMode = "recursive";
-    } // hash_ // (removeAttrs args (["name" "hash" "sha256"] ++ (lib.optional (src == null) "src"))));
-
-  in lib.setFunctionArgs f (lib.functionArgs f) // {
-    inherit tests;
-  };
+  fetchYarnDeps =
+    let
+      f =
+        {
+          name ? "offline",
+          src ? null,
+          hash ? "",
+          sha256 ? "",
+          ...
+        }@args:
+        let
+          hash_ =
+            if hash != "" then
+              {
+                outputHashAlgo = null;
+                outputHash = hash;
+              }
+            else if sha256 != "" then
+              {
+                outputHashAlgo = "sha256";
+                outputHash = sha256;
+              }
+            else
+              {
+                outputHashAlgo = "sha256";
+                outputHash = lib.fakeSha256;
+              };
+        in
+        stdenv.mkDerivation (
+          {
+            inherit name;
+
+            dontUnpack = src == null;
+            dontInstall = true;
+
+            nativeBuildInputs = [
+              prefetch-yarn-deps
+              cacert
+            ];
+            GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+            NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+            buildPhase = ''
+              runHook preBuild
+
+              yarnLock=''${yarnLock:=$PWD/yarn.lock}
+              mkdir -p $out
+              (cd $out; prefetch-yarn-deps --verbose --builder $yarnLock)
+
+              runHook postBuild
+            '';
+
+            outputHashMode = "recursive";
+          }
+          // hash_
+          // (removeAttrs args (
+            [
+              "name"
+              "hash"
+              "sha256"
+            ]
+            ++ (lib.optional (src == null) "src")
+          ))
+        );
+    in
+    lib.setFunctionArgs f (lib.functionArgs f) // { inherit tests; };
 }
