From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker: drop
Date: Mon, 14 Jul 2025 20:31:18 +0000
Message-ID: <424038.c3070889783@nixpkgs.nixlore.dev>
In-Reply-To: <424038@nixpkgs.nixlore.dev>
References: <424038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424038#issuecomment-3070889783
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had some time today so I took a crack at it.

I first tried to revert to the setup in https://github.com/NixOS/nixpkgs/pull/424038#issuecomment-3060422933, but putting four FODs in the cache just to produce the same `dist` web folder on all platforms didn't sit right with me. Nor do I particularly like putting a npm `package.lock` file in the nixpkgs tarball. 

Bun doesn't seem to have any stable _offline_ cache capability like npm and yarn, and cannot be forced to download all artifacts for all platforms into its local pullthrough cache. I did find `bun install --yarn` which converts the bun lock file to a yarn lock file, which is what the diff below is based on, however then `yarn install` fails with `error Couldn't find any versions for "type-check" that matches "~0.4.0" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.`... This is despite `https___registry.npmjs.org_type_check___type_check_0.4.0.tgz` having been downloaded

Current progress:

```patch
diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
index 91b60a356514..f943203d2a41 100644
--- a/pkgs/by-name/cu/cup-docker/package.nix
+++ b/pkgs/by-name/cu/cup-docker/package.nix
@@ -2,9 +2,10 @@
   rustPlatform,
   fetchFromGitHub,
   lib,
-  stdenvNoCC,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
   bun,
-  nodejs-slim_latest,
   nix-update-script,
   withServer ? true,
 }:
@@ -20,58 +21,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-ciH3t2L2eJhk1+JXTqEJSuHve8OuVod7AuQ3iFWmKRE=";
   };
 
-  web = lib.optionalDrvAttr withServer (
-    stdenvNoCC.mkDerivation {
-      pname = "${finalAttrs.pname}-web";
-
-      inherit (finalAttrs) version src;
-      sourceRoot = "${finalAttrs.src.name}/web";
-
-      outputHash = "sha256-Ac1PJYmTQv9XrmhmF1p77vdXh8252hz0CUKxJA+VQR4=";
-      outputHashAlgo = "sha256";
-      outputHashMode = "recursive";
-
-      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-        "GIT_PROXY_COMMAND"
-        "SOCKS_SERVER"
-      ];
-
-      nativeBuildInputs = [
-        bun
-        nodejs-slim_latest
-      ];
-
-      configurePhase = ''
-        runHook preConfigure
-
-        bun install --no-progress --frozen-lockfile
-        # patchShebangs doesn't work
-        substituteInPlace node_modules/.bin/{vite,tsc} \
-          --replace-fail "/usr/bin/env node" "${nodejs-slim_latest}/bin/node"
-
-        runHook postConfigure
-      '';
-
-      buildPhase = ''
-        runHook preBuild
-
-        bun run build
-
-        runHook postBuild
-      '';
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p $out/dist
-        cp -R ./dist $out
+  cargoHash = "sha256-L9zugOwlPwpdtjV87dT1PH7FAMJYHYFuvfyOfPe5b2k=";
 
-        runHook postInstall
-      '';
-    }
-  );
+  yarnOfflineCache = fetchYarnDeps {
+    name = "${finalAttrs.pname}-yarn-deps-${finalAttrs.version}";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/web";
+    hash = "sha256-4onJtIqZtVJ1m5gKEznZJ6SmCuIwHRMAMUJulwHA2v8=";
+    preBuild = ''
+      ${lib.getExe bun} install --no-progress --frozen-lockfile --dry-run --yarn
+    '';
+  };
 
-  cargoHash = "sha256-L9zugOwlPwpdtjV87dT1PH7FAMJYHYFuvfyOfPe5b2k=";
+  nativeBuildInputs = lib.optionals withServer [
+    yarnConfigHook
+    yarnBuildHook
+  ];
 
   buildNoDefaultFeatures = true;
   buildFeatures =
@@ -82,24 +47,42 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "server"
     ];
 
-  preConfigure = lib.optionalString withServer ''
-    cp -r $web/dist src/static
+  dontYarnInstallDeps = true; # wrong work dir
+  postConfigure = lib.optionalString withServer ''
+    pushd web
+
+    # this skips the out-of-date check, so we put the version in yarnOfflineCache.name
+    cp $yarnOfflineCache/yarn.lock .
+    chmod +w yarn.lock
+    yarnConfigHook
+
+    popd
+  '';
+
+  dontYarnBuild = true; # wrong work dir
+  preBuild = lib.optionalString withServer ''
+    pushd web
+
+    yarnBuildHook
+    cp -r dist ../src/static
+
+    popd
   '';
 
   passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "web"
-      ];
-    };
+    updateScript = nix-update-script { };
   };
```

Any ideas? If no novel ideas are found, should we (a) hash four FODs, (b) check in huge lock file, (c) leave it and migrate the moment https://github.com/NixOS/nixpkgs/pull/414837 is merged, or (d) drop the package?
