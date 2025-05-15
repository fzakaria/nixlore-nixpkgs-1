From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] added test case and improved api
Date: Thu, 15 May 2025 19:12:19 +0000
Message-ID: <407434.patch.02b2beed9e15@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/02b2beed9e15f40fa3d68e1fcf160b7ffedacf7e
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../javascript.section.md                     | 14 +++++++--
 .../deno/build-deno-package/default.nix       | 14 +++++++--
 .../hooks/deno-build-hook.sh                  | 14 +++++++--
 pkgs/test/build-deno-package/default.nix      |  1 +
 .../build-deno-package/external/default.nix   | 30 +++++++++++++++++++
 .../build-deno-package/workspaces/default.nix |  5 ++--
 6 files changed, 67 insertions(+), 11 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 3ec282ee737c..96865722a9b8 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -908,8 +908,8 @@ Related options:
 
 : The Flags passed to `deno install`.
 
-: _Default:_ `[ "--allow-scripts" "--frozen" ]` for `buildDenoDeps`
 : _Default:_ `[ "--allow-scripts" "--frozen" "--cached-only" ]` for `buildDenoPackage`
+: _Default:_ `[ "--allow-scripts" "--frozen" ]` for `buildDenoDeps` (`"--cached-only"` is filtered out)
 
 #### Private registries {#javascript-buildDenoPackage-private-registries}
 There are currently 2 options, which enable the use of private registries in a `buildDenoPackage` derivation.
@@ -1017,7 +1017,11 @@ Related options:
 
 *`denoCompileFlags`* (Array of string; optional)
 
-: Flags passed to `deno compile`.
+: Flags passed to `deno compile [denoTaskFlags] ${binaryEntrypointPath} [extraCompileFlags]`.
+
+*`extraCompileFlags`* (Array of string; optional)
+
+: Flags passed to `deno compile [denoTaskFlags] ${binaryEntrypointPath} [extraCompileFlags]`.
 
 *`binaryEntrypointPath`* (String or null; optional)
 
@@ -1093,7 +1097,11 @@ Related options:
 
 *`denoTaskFlags`* (Array of strings; optional)
 
-: The flags passed to `deno task`.
+: The flags passed to `deno task [denoTaskFlags] ${denoTaskScript} [extraTaskFlags]`.
+
+*`extraTaskFlags`* (Array of strings; optional)
+
+: The flags passed to `deno task [denoTaskFlags] ${denoTaskScript} [extraTaskFlags]`.
 
 *`denoTaskPrefix`* (String; optional)
 
diff --git a/pkgs/build-support/deno/build-deno-package/default.nix b/pkgs/build-support/deno/build-deno-package/default.nix
index 358034bd735a..d29bc07acd43 100644
--- a/pkgs/build-support/deno/build-deno-package/default.nix
+++ b/pkgs/build-support/deno/build-deno-package/default.nix
@@ -65,16 +65,20 @@
   binaryEntrypointPath ? null,
   # Flags to pass to all deno commands.
   denoFlags ? [ ],
-  # Flags to pass to `deno task ${denoTaskScript}`.
+  # Flags to pass to `deno task [denoTaskFlags] ${denoTaskScript}`.
   denoTaskFlags ? [ ],
-  # Flags to pass to `deno compile`.
+  # Flags to pass to `deno compile [denoTaskFlags] ${binaryEntrypointPath}`.
   denoCompileFlags ? [ ],
-  # Flags to pass to `deno install`.
+  # Flags to pass to `deno install [denoInstallFlags]`.
   denoInstallFlags ? [
     "--allow-scripts"
     "--frozen"
     "--cached-only"
   ],
+  # Flags to pass to `deno task [denoTaskFlags] ${denoTaskScript} [extraTaskFlags]`.
+  extraTaskFlags ? [ ],
+  # Flags to pass to `deno compile [denoTaskFlags] ${binaryEntrypointPath} [extraCompileFlags]`.
+  extraCompileFlags ? [ ],
   nativeBuildInputs ? [ ],
   dontFixup ? true,
   # Custom denoConfigHook
@@ -98,6 +102,8 @@ let
   denoTaskFlags_ = builtins.concatStringsSep " " denoTaskFlags;
   denoCompileFlags_ = builtins.concatStringsSep " " denoCompileFlags;
   denoInstallFlags_ = builtins.concatStringsSep " " denoInstallFlags;
+  extraTaskFlags_ = builtins.concatStringsSep " " extraTaskFlags;
+  extraCompileFlags_ = builtins.concatStringsSep " " extraCompileFlags;
 
   args' = builtins.removeAttrs args [ "denoDepsInjectedEnvVars" ];
 
@@ -133,6 +139,8 @@ stdenvNoCC.mkDerivation (
       denoTaskFlags_
       denoCompileFlags_
       denoInstallFlags_
+      extraTaskFlags_
+      extraCompileFlags_
       binaryEntrypointPath
       hostPlatform_
       denoWorkspacePath
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh b/pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh
index cdb3051eaa6d..66ffb51d3efa 100644
--- a/pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh
+++ b/pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh
@@ -16,12 +16,20 @@ denoBuildHook() {
     deno compile \
       --output "$package_name" \
       --target "$hostPlatform_" \
-      "${denoWorkspacePath+$denoWorkspacePath/}$binaryEntrypointPath" \
       $denoCompileFlags \
-      $denoFlags
+      $denoFlags \
+      "${denoWorkspacePath+$denoWorkspacePath/}$binaryEntrypointPath"
+      $extraCompileFlags \
 
   elif [ -n "${denoTaskScript-}" ]; then
-    if ! @denoTaskPrefix@ deno task ${denoWorkspacePath+--cwd=$denoWorkspacePath} "$denoTaskScript" $denoTaskFlags $denoFlags @denoTaskSuffix@; then
+    if ! @denoTaskPrefix@ \
+      deno task \
+      ${denoWorkspacePath+--cwd=$denoWorkspacePath} \
+      $denoTaskFlags \
+      $denoFlags \
+      "$denoTaskScript" \
+      $extraTaskFlags \
+      @denoTaskSuffix@; then
       echo
       echo 'ERROR: `deno task` failed'
       echo
diff --git a/pkgs/test/build-deno-package/default.nix b/pkgs/test/build-deno-package/default.nix
index 3529a2ca15ee..9b57c65a1a35 100644
--- a/pkgs/test/build-deno-package/default.nix
+++ b/pkgs/test/build-deno-package/default.nix
@@ -12,5 +12,6 @@
   inherit (pkgs.callPackage ./external { })
     readma-cli-linux
     fresh-init-cli-linux
+    invidious-companion-cli-linux
     ;
 }
diff --git a/pkgs/test/build-deno-package/external/default.nix b/pkgs/test/build-deno-package/external/default.nix
index 3a8e123d3f61..4eb0b5d9eec0 100644
--- a/pkgs/test/build-deno-package/external/default.nix
+++ b/pkgs/test/build-deno-package/external/default.nix
@@ -27,4 +27,34 @@
     binaryEntrypointPath = "./src/mod.ts";
     targetSystem = "x86_64-linux";
   };
+  invidious-companion-cli-linux = buildDenoPackage {
+    pname = "invidious-companion-cli";
+    version = "";
+    denoDepsHash = "sha256-z78m/Na2jvUARi4cTQvtFnD6iF7YX9Vzh2D6DBSj/HA=";
+    src = fetchFromGitHub {
+      owner = "iv-org";
+      repo = "invidious-companion";
+      rev = "a34c27ff63e51f9e3adc0e8647cd12382f8f1ffe";
+      hash = "sha256-/S8F7G8li12k0objsdFuh+mle6p2mk8zNUUCrG9hgns=";
+    };
+    binaryEntrypointPath = "src/main.ts";
+    denoCompileFlags = [
+      "--include=./src/lib/helpers/youtubePlayerReq.ts"
+      "--include=./src/lib/helpers/getFetchClient.ts"
+      "--allow-import=github.com:443,jsr.io:443,cdn.jsdelivr.net:443,esm.sh:443,deno.land:443"
+      "--allow-net"
+      "--allow-env"
+      "--allow-read"
+      "--allow-sys=hostname"
+      "--allow-write=/var/tmp/youtubei.js"
+    ];
+    denoInstallFlags = [
+      "--allow-scripts"
+      "--frozen"
+      "--cached-only"
+      "--entrypoint"
+      "src/main.ts"
+    ];
+    targetSystem = "x86_64-linux";
+  };
 }
diff --git a/pkgs/test/build-deno-package/workspaces/default.nix b/pkgs/test/build-deno-package/workspaces/default.nix
index 64134c388886..59113e3bba90 100644
--- a/pkgs/test/build-deno-package/workspaces/default.nix
+++ b/pkgs/test/build-deno-package/workspaces/default.nix
@@ -6,11 +6,12 @@ rec {
     denoDepsHash = "sha256-Qvn3g+2NeWpNCfmfqXtPcJU4+LwrOSh1nq51xAbZZhk=";
     src = nix-gitignore.gitignoreSource [ ] ./.;
     denoWorkspacePath = "./sub1";
-    denoTaskFlags = [
+    extraTaskFlags = [
       "--text"
       "sub1"
     ];
     denoTaskSuffix = ">out.txt";
+
     installPhase = ''
       cp out.txt $out
     '';
@@ -20,7 +21,7 @@ rec {
     version = "0.1.0";
     inherit (sub1) denoDeps src;
     denoWorkspacePath = "./sub2";
-    denoTaskFlags = [
+    extraTaskFlags = [
       "--text"
       "sub2"
     ];
