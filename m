From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pnpm: format
Date: Wed, 16 Oct 2024 17:18:00 +0000
Message-ID: <349093.patch.b6f2a8b54a18@nixpkgs.nixlore.dev>
In-Reply-To: <349093@nixpkgs.nixlore.dev>
References: <349093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349093/commits/b6f2a8b54a18ce449efe9410fa5fba7a9dc74b41
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix       |   8 +-
 .../tools/pnpm/fetch-deps/default.nix         | 118 +++++++++---------
 .../tools/pnpm/fetch-deps/serve.nix           |   7 +-
 pkgs/development/tools/pnpm/generic.nix       |  70 ++++++-----
 4 files changed, 114 insertions(+), 89 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 997d7e62bdba..4e4753eff8cd 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -1,4 +1,8 @@
-{ lib, callPackage }:
+{
+  lib,
+  callPackage,
+}:
+
 let
   inherit (lib) mapAttrs' nameValuePair;
 
@@ -13,7 +17,7 @@ let
     };
   };
 
-  callPnpm = variant: callPackage ./generic.nix {inherit (variant) version hash;};
+  callPnpm = variant: callPackage ./generic.nix { inherit (variant) version hash; };
 
   mkPnpm = versionSuffix: variant: nameValuePair "pnpm_${versionSuffix}" (callPnpm variant);
 in
diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
index 4ef68fdd50c8..d89160064406 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/default.nix
@@ -9,6 +9,7 @@
   pnpm,
   yq,
 }:
+
 {
   fetchDeps =
     {
@@ -31,76 +32,79 @@
             outputHash = "";
             outputHashAlgo = "sha256";
           };
-      installFlags = lib.optionalString (pnpmWorkspace != "")  "--filter=${pnpmWorkspace}";
+      installFlags = lib.optionalString (pnpmWorkspace != "") "--filter=${pnpmWorkspace}";
     in
-    stdenvNoCC.mkDerivation (finalAttrs: (
-      args'
-      // {
-        name = "${pname}-pnpm-deps";
+    stdenvNoCC.mkDerivation (
+      finalAttrs:
+      (
+        args'
+        // {
+          name = "${pname}-pnpm-deps";
 
-        nativeBuildInputs = [
-          cacert
-          jq
-          moreutils
-          pnpm
-          yq
-        ];
+          nativeBuildInputs = [
+            cacert
+            jq
+            moreutils
+            pnpm
+            yq
+          ];
 
-        impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+          impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
-        installPhase = ''
-          runHook preInstall
+          installPhase = ''
+            runHook preInstall
 
-          lockfileVersion="$(yq -r .lockfileVersion pnpm-lock.yaml)"
-          if [[ ''${lockfileVersion:0:1} -gt ${lib.versions.major pnpm.version} ]]; then
-            echo "ERROR: lockfileVersion $lockfileVersion in pnpm-lock.yaml is too new for the provided pnpm version ${lib.versions.major pnpm.version}!"
-            exit 1
-          fi
+            lockfileVersion="$(yq -r .lockfileVersion pnpm-lock.yaml)"
+            if [[ ''${lockfileVersion:0:1} -gt ${lib.versions.major pnpm.version} ]]; then
+              echo "ERROR: lockfileVersion $lockfileVersion in pnpm-lock.yaml is too new for the provided pnpm version ${lib.versions.major pnpm.version}!"
+              exit 1
+            fi
 
-          export HOME=$(mktemp -d)
-          pnpm config set store-dir $out
-          # Some packages produce platform dependent outputs. We do not want to cache those in the global store
-          pnpm config set side-effects-cache false
-          # As we pin pnpm versions, we don't really care about updates
-          pnpm config set update-notifier false
-          # Run any additional pnpm configuration commands that users provide.
-          ${prePnpmInstall}
-          # pnpm is going to warn us about using --force
-          # --force allows us to fetch all dependencies including ones that aren't meant for our host platform
-          pnpm install \
-              --force \
-              --ignore-scripts \
-              ${installFlags} \
-              --frozen-lockfile
+            export HOME=$(mktemp -d)
+            pnpm config set store-dir $out
+            # Some packages produce platform dependent outputs. We do not want to cache those in the global store
+            pnpm config set side-effects-cache false
+            # As we pin pnpm versions, we don't really care about updates
+            pnpm config set update-notifier false
+            # Run any additional pnpm configuration commands that users provide.
+            ${prePnpmInstall}
+            # pnpm is going to warn us about using --force
+            # --force allows us to fetch all dependencies including ones that aren't meant for our host platform
+            pnpm install \
+                --force \
+                --ignore-scripts \
+                ${installFlags} \
+                --frozen-lockfile
 
-          runHook postInstall
-        '';
+            runHook postInstall
+          '';
 
-        fixupPhase = ''
-          runHook preFixup
+          fixupPhase = ''
+            runHook preFixup
 
-          # Remove timestamp and sort the json files
-          rm -rf $out/v3/tmp
-          for f in $(find $out -name "*.json"); do
-            jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
-          done
+            # Remove timestamp and sort the json files
+            rm -rf $out/v3/tmp
+            for f in $(find $out -name "*.json"); do
+              jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
+            done
 
-          runHook postFixup
-        '';
+            runHook postFixup
+          '';
 
-        passthru = {
-          serve = callPackage ./serve.nix {
-            inherit pnpm;
-            pnpmDeps = finalAttrs.finalPackage;
+          passthru = {
+            serve = callPackage ./serve.nix {
+              inherit pnpm;
+              pnpmDeps = finalAttrs.finalPackage;
+            };
           };
-        };
 
-        dontConfigure = true;
-        dontBuild = true;
-        outputHashMode = "recursive";
-      }
-      // hash'
-    ));
+          dontConfigure = true;
+          dontBuild = true;
+          outputHashMode = "recursive";
+        }
+        // hash'
+      )
+    );
 
   configHook = makeSetupHook {
     name = "pnpm-config-hook";
diff --git a/pkgs/development/tools/pnpm/fetch-deps/serve.nix b/pkgs/development/tools/pnpm/fetch-deps/serve.nix
index a44022d841dc..a60aaa3b928f 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/serve.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/serve.nix
@@ -1,4 +1,9 @@
-{ writeShellApplication, pnpm, pnpmDeps }:
+{
+  writeShellApplication,
+  pnpm,
+  pnpmDeps,
+}:
+
 writeShellApplication {
   name = "serve-pnpm-store";
 
diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index e3a0055ec318..1c6c1dfec6d3 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -7,10 +7,11 @@
   nodejs,
   testers,
   withNode ? true,
-
   version,
   hash,
-}: stdenvNoCC.mkDerivation (finalAttrs: {
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pnpm";
   inherit version;
 
@@ -26,7 +27,10 @@
 
   buildInputs = lib.optionals withNode [ nodejs ];
 
-  nativeBuildInputs = [ installShellFiles nodejs ];
+  nativeBuildInputs = [
+    installShellFiles
+    nodejs
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -40,40 +44,48 @@
   '';
 
   postInstall =
-    if lib.toInt (lib.versions.major version) < 9 then ''
-      export HOME="$PWD"
-      node $out/bin/pnpm install-completion bash
-      node $out/bin/pnpm install-completion fish
-      node $out/bin/pnpm install-completion zsh
-      sed -i '1 i#compdef pnpm' .config/tabtab/zsh/pnpm.zsh
-      installShellCompletion \
-        .config/tabtab/bash/pnpm.bash \
-        .config/tabtab/fish/pnpm.fish \
-        .config/tabtab/zsh/pnpm.zsh
-    '' else ''
-      node $out/bin/pnpm completion bash >pnpm.bash
-      node $out/bin/pnpm completion fish >pnpm.fish
-      node $out/bin/pnpm completion zsh >pnpm.zsh
-      sed -i '1 i#compdef pnpm' pnpm.zsh
-      installShellCompletion pnpm.{bash,fish,zsh}
-    '';
+    if lib.toInt (lib.versions.major version) < 9 then
+      ''
+        export HOME="$PWD"
+        node $out/bin/pnpm install-completion bash
+        node $out/bin/pnpm install-completion fish
+        node $out/bin/pnpm install-completion zsh
+        sed -i '1 i#compdef pnpm' .config/tabtab/zsh/pnpm.zsh
+        installShellCompletion \
+          .config/tabtab/bash/pnpm.bash \
+          .config/tabtab/fish/pnpm.fish \
+          .config/tabtab/zsh/pnpm.zsh
+      ''
+    else
+      ''
+        node $out/bin/pnpm completion bash >pnpm.bash
+        node $out/bin/pnpm completion fish >pnpm.fish
+        node $out/bin/pnpm completion zsh >pnpm.zsh
+        sed -i '1 i#compdef pnpm' pnpm.zsh
+        installShellCompletion pnpm.{bash,fish,zsh}
+      '';
 
-  passthru = let
-    fetchDepsAttrs = callPackages ./fetch-deps { pnpm = finalAttrs.finalPackage; };
-  in {
-    inherit (fetchDepsAttrs) fetchDeps configHook;
+  passthru =
+    let
+      fetchDepsAttrs = callPackages ./fetch-deps { pnpm = finalAttrs.finalPackage; };
+    in
+    {
+      inherit (fetchDepsAttrs) fetchDeps configHook;
 
-    tests.version = lib.optionalAttrs withNode (
-      testers.testVersion { package = finalAttrs.finalPackage; }
-    );
-  };
+      tests.version = lib.optionalAttrs withNode (
+        testers.testVersion { package = finalAttrs.finalPackage; }
+      );
+    };
 
   meta = with lib; {
     description = "Fast, disk space efficient package manager for JavaScript";
     homepage = "https://pnpm.io/";
     changelog = "https://github.com/pnpm/pnpm/releases/tag/v${finalAttrs.version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ Scrumplex gepbird ];
+    maintainers = with maintainers; [
+      Scrumplex
+      gepbird
+    ];
     platforms = platforms.all;
     mainProgram = "pnpm";
   };
