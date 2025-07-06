From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pub2nix.generators.linkPackageConfig: set languageVersion for root package
Date: Sun, 06 Jul 2025 16:23:37 +0000
Message-ID: <422970.patch.cf57cdeb3b8b@nixpkgs.nixlore.dev>
In-Reply-To: <422970@nixpkgs.nixlore.dev>
References: <422970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422970/commits/cf57cdeb3b8be7d8ab2efc0c93eefd84d39f1f95
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/build-dart-application/default.nix   |  1 +
 .../build-dart-application/generators.nix     | 27 ++++++++++++++-----
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index 444930985f8e..5ff4d0a3ef23 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -101,6 +101,7 @@ let
     } // sdkSourceBuilders;
   };
   packageConfig = generators.linkPackageConfig {
+    inherit pubspecLock;
     packageConfig = pub2nix.generatePackageConfig {
       pname = if args.pname != null then "${args.pname}-${args.version}" else null;
 
diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
index 0d6095dc3fc0..409de4cb5d4f 100644
--- a/pkgs/build-support/dart/build-dart-application/generators.nix
+++ b/pkgs/build-support/dart/build-dart-application/generators.nix
@@ -49,6 +49,7 @@ let
   # Adds the root package to a dependency package_config.json file from pub2nix.
   linkPackageConfig =
     {
+      pubspecLock,
       packageConfig,
       extraSetupCommands ? "",
     }:
@@ -67,15 +68,27 @@ let
 
         dontBuild = true;
 
-        installPhase = ''
-          runHook preInstall
+        installPhase =
+          let
+            m = builtins.match "^[[:space:]]*(\\^|>=|>)?[[:space:]]*([0-9]+\\.[0-9]+)\\.[0-9]+.*$" pubspecLock.sdks.dart;
+            languageVersion =
+              if m != null then
+                (builtins.elemAt m 1)
+              else if pubspecLock.sdks.dart == "any" then
+                "null"
+              else
+                # https://github.com/dart-lang/pub/blob/15b96589066884300a30bdc356566f3398794857/lib/src/language_version.dart#L109
+                "2.7";
+          in
+          ''
+            runHook preInstall
 
-          packageName="$(yq --raw-output .name pubspec.yaml)"
-          jq --arg name "$packageName" '.packages |= . + [{ name: $name, rootUri: "../", packageUri: "lib/" }]' '${packageConfig}' > "$out"
-          ${extraSetupCommands}
+            packageName="$(yq --raw-output .name pubspec.yaml)"
+            jq --arg name "$packageName" --arg languageVersion ${languageVersion} '.packages |= . + [{ name: $name, rootUri: "../", packageUri: "lib/", languageVersion: (if $languageVersion == "null" then null else $languageVersion end) }]' '${packageConfig}' > "$out"
+            ${extraSetupCommands}
 
-          runHook postInstall
-        '';
+            runHook postInstall
+          '';
       }
     );
 in
