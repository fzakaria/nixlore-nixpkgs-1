From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.9.0 -> 0.10.0
Date: Sun, 27 Apr 2025 13:51:43 +0000
Message-ID: <402024.c2833470191@nixpkgs.nixlore.dev>
In-Reply-To: <402024@nixpkgs.nixlore.dev>
References: <402024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402024#issuecomment-2833470191
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other approach ends early with an error about corepack being required.
```
element-call> building '/nix/store/fi98pp71bcpzkgq8d6rf2a8swa83v98h-element-call-0.10.0.drv'
element-call> Running phase: unpackPhase
element-call> unpacking source archive /nix/store/rg37qh5rv7y4wcv9vznv9pbgy2zv08wf-source
element-call> source root is source
element-call> Running phase: patchPhase
element-call> Running phase: updateAutotoolsGnuConfigScriptsPhase
element-call> Running phase: configurePhase
element-call> /build/source/writable/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c /build/source
element-call> Executing yarnConfigHook
element-call> Validating consistency between /build/source/writable/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c/yarn.lock and /nix/store/qrnv43w6vi23fnjdlx0049grm6djvrfg-offline/yarn.lock
error This project's package.json defines "packageManager": "yarn@4.7.0". However the current global version of Yarn is 1.22.22.
element-call> 
element-call> Presence of the "packageManager" field indicates that the project is meant to be used with Corepack, a tool included by default with all official Node.js distributions starting from 16.9 and 14.19.
element-call> Corepack must currently be enabled by running corepack enable in your terminal. For more information, check out https://yarnpkg.com/corepack.
```
```patch
diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 8ead3a758658..9ae38a8bc250 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchYarnDeps,
   git,
   yarn-berry,
   yarnBuildHook,
+  yarnConfigHook,
   npmHooks,
   nodejs,
 }:
@@ -20,14 +22,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hKlzp6dDYRp1fM6soho84nP0phkQkaGJEGUf0MqzQGc=";
   };
 
-  postPatch = ''
-    mkdir $TMPDIR/bin
-    export PATH=$TMPDIR/bin:$PATH
-    cat <<EOF > $TMPDIR/bin/rimraf
-      #!/bin/sh
-      rm -rfv "$@"
-    EOF
-    chmod +x $TMPDIR/bin/rimraf
+  matrixJsSdkRevision = "19b1b901f575755d29d1fe03ca48cbf7c1cae05c";
+  matrixJsSdkOfflineCache = fetchYarnDeps {
+    yarnLock =  "${finalAttrs.offlineCache}/checkouts/${finalAttrs.matrixJsSdkRevision}/yarn.lock";
+    hash = "sha256-pi2MW+58DCkHJDOxMWeXzF+v+5JhJFGQcUgsRsYjNvw=";
+  };
+
+  dontYarnInstallDeps = true;
+  preConfigure = ''
+    cp -r $offlineCache writable
+    pushd writable/checkouts/${finalAttrs.matrixJsSdkRevision}/
+    offlineCache=$matrixJsSdkOfflineCache yarnConfigHook
+    popd
+    offlineCache=writable
   '';
 
   missingHashes = ./missing-hashes.json;
@@ -40,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     git
     yarn-berry.yarnBerryConfigHook
     yarnBuildHook
+    yarnConfigHook
     nodejs
     npmHooks.npmInstallHook
   ];
