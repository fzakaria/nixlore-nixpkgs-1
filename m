From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] WIP: opencode: switch to bun.fetchDeps and bun.configHook
Date: Fri, 24 Jan 2025 04:52:23 +0000
Message-ID: <376299.patch.2820f8b92d58@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299/commits/2820f8b92d5812a6f534a33456cd006a258b88b3
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 129 ++++++---------------------
 1 file changed, 25 insertions(+), 104 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 9e65497b68aa..2affd7cb8f7e 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -7,7 +7,6 @@
   installShellFiles,
   makeBinaryWrapper,
   models-dev,
-  nodejs,
   nix-update-script,
   ripgrep,
   sysctl,
@@ -15,78 +14,6 @@
   wayland,
   writableTmpDirAsHomeHook,
 }:
-let
-  node_modules =
-    finalAttrs:
-    stdenv.mkDerivation {
-      pname = "${finalAttrs.pname}-node_modules";
-      inherit (finalAttrs) version src;
-
-      __structuredAttrs = true;
-      strictDeps = true;
-
-      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-        "GIT_PROXY_COMMAND"
-        "SOCKS_SERVER"
-      ];
-
-      nativeBuildInputs = [
-        bun
-        writableTmpDirAsHomeHook
-      ];
-
-      dontConfigure = true;
-
-      buildPhase = ''
-        runHook preBuild
-
-        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-        bun install \
-          --cpu="*" \
-          --filter './' \
-          --filter './packages/cli' \
-          --filter './packages/desktop' \
-          --filter './packages/app' \
-          --frozen-lockfile \
-          --ignore-scripts \
-          --no-progress \
-          --os="*"
-
-        bun --bun ./nix/scripts/canonicalize-node-modules.ts
-        bun --bun ./nix/scripts/normalize-bun-binaries.ts
-
-        runHook postBuild
-      '';
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p $out
-        find . -type d -name node_modules -exec cp -R --parents {} $out \;
-
-        # opencode targets only Linux and Darwin (see meta.platforms), so the
-        # Windows executables that "bun install --os=*" fetches are never
-        # executed. Dropping them keeps the output reproducible on hosts whose
-        # security endpoint agents scan the store, and removes the vulnerable
-        # bundled 7za.exe that will be quarantined.
-        find $out -type f -name '*.exe' -delete
-
-        runHook postInstall
-      '';
-
-      # NOTE: Required else we get errors that our fixed-output derivation references store paths
-      dontFixup = true;
-
-      outputHash =
-        if stdenv.hostPlatform.isLinux then
-          "sha256-zaRjXditlZ8C741SeBv8n0ChlfYFrD/l0fKcuo2dxrI="
-        else if stdenv.hostPlatform.isDarwin then
-          "sha256-LVqM4EJpSYmAFOJpyXwj0YySJx/ip2aXR8SrufVOHtE="
-        else
-          throw "Unsupported platform";
-      outputHashMode = "recursive";
-    };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
   version = "2.3.0";
@@ -101,27 +28,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7vw0TcaFsMN+XbZoU1gwHE1r8ppPPK0CTQqPbVQozT8=";
   };
 
-  postPatch =
-    # Relax Bun version check to be a warning instead of an error
-    ''
-      substituteInPlace packages/script/src/index.ts \
-        --replace-fail \
-        'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
-        'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
-    ''
-    # Avoid requiring prettier just to format the schema JSON
-    + ''
-      substituteInPlace packages/cli/script/schema.ts \
-        --replace-fail 'import { format } from "prettier"' 'const format = (s: string) => JSON.stringify(JSON.parse(s), null, 2)'
-    '';
+  bunWorkspaces = [ "./packages/opencode" ];
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      bunWorkspaces
+      ;
+    hash = "";
 
-  node_modules = node_modules finalAttrs;
+  };
 
   nativeBuildInputs = [
-    bun
+    bun.configHook
     installShellFiles
     makeBinaryWrapper
-    nodejs
     writableTmpDirAsHomeHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -136,15 +58,19 @@ stdenv.mkDerivation (finalAttrs: {
     NODE_OPTIONS = "--max-old-space-size=4096";
   };
 
-  configurePhase = ''
-    runHook preConfigure
-
-    cp -R "$node_modules"/. .
-    patchShebangs node_modules
-    patchShebangs packages/*/node_modules
-
-    runHook postConfigure
-  '';
+  postPatch =
+    # Relax Bun version check to be a warning instead of an error
+    ''
+      substituteInPlace packages/script/src/index.ts \
+        --replace-fail \
+        'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
+        'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
+    ''
+    # Avoid requiring prettier just to format the schema JSON
+    + ''
+      substituteInPlace packages/cli/script/schema.ts \
+        --replace-fail 'import { format } from "prettier"' 'const format = (s: string) => JSON.stringify(JSON.parse(s), null, 2)'
+    '';
 
   buildPhase = ''
     runHook preBuild
@@ -213,12 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
       config = "${finalAttrs.finalPackage}/share/config.json";
       theme = "${finalAttrs.finalPackage}/share/theme.json";
     };
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "node_modules"
-      ];
-    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
