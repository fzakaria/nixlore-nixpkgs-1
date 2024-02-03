From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnet: reorg phase 1 - eval passes with aliases
Date: Sat, 03 Feb 2024 19:36:23 +0000
Message-ID: <286134.patch.af3f6302b04f@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134/commits/af3f6302b04fbbaef347f24e4fd6a1edb71de7e4
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/9/default.nix            |  2 +-
 pkgs/development/compilers/dotnet/default.nix | 55 +++++++++++--------
 pkgs/development/compilers/dotnet/update.sh   |  9 ++-
 .../compilers/dotnet/versions/6.0.nix         |  6 +-
 .../compilers/dotnet/versions/7.0.nix         |  6 +-
 .../compilers/dotnet/versions/8.0.102.nix     |  6 +-
 .../compilers/dotnet/versions/8.0.nix         |  6 +-
 .../compilers/dotnet/versions/9.0.nix         |  6 +-
 pkgs/top-level/aliases.nix                    | 15 +++++
 pkgs/top-level/all-packages.nix               | 16 ------
 10 files changed, 68 insertions(+), 59 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/9/default.nix b/pkgs/development/compilers/dotnet/9/default.nix
index 2c7c83aaa6be..a3d5da08f09f 100644
--- a/pkgs/development/compilers/dotnet/9/default.nix
+++ b/pkgs/development/compilers/dotnet/9/default.nix
@@ -5,5 +5,5 @@
   releaseInfoFile = ./release-info.json;
   allowPrerelease = true;
   depsFile = ./deps.nix;
-  bootstrapSdk = dotnetCorePackages.sdk_9_0;
+  bootstrapSdk = dotnetCorePackages.dotnet_9-bin.sdk;
 }
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 47c3e21e51a4..1956188c502a 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -14,13 +14,6 @@ let
     buildNetSdk = attrs: buildDotnet (attrs // { type = "sdk"; });
   };
 
-  ## Files in versions/ are generated automatically by update.sh ##
-  dotnet_6_0 = import ./versions/6.0.nix buildAttrs;
-  dotnet_7_0 = import ./versions/7.0.nix buildAttrs;
-  dotnet_8_0 = import ./versions/8.0.nix buildAttrs;
-  dotnet_8_0_102 = import ./versions/8.0.102.nix buildAttrs;
-  dotnet_9_0 = import ./versions/9.0.nix buildAttrs;
-
   runtimeIdentifierMap = {
     "x86_64-linux" = "linux-x64";
     "aarch64-linux" = "linux-arm64";
@@ -32,19 +25,37 @@ let
 
   # Convert a "stdenv.hostPlatform.system" to a dotnet RID
   systemToDotnetRid = system: runtimeIdentifierMap.${system} or (throw "unsupported platform ${system}");
+
+  pkgs = rec {
+    inherit systemToDotnetRid;
+
+    combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) {};
+
+    ## Files in versions/ are generated automatically by update.sh ##
+    dotnet_6-bin = import ./versions/6.0.nix buildAttrs;
+    dotnet_7-bin = import ./versions/7.0.nix buildAttrs;
+    dotnet_8-bin = import ./versions/8.0.nix buildAttrs;
+    dotnet_8_0_102-bin = import ./versions/8.0.102.nix buildAttrs;
+    dotnet_9-bin = import ./versions/9.0.nix buildAttrs;
+
+    dotnet_8 = recurseIntoAttrs (callPackage ./8 { bootstrapSdk = dotnet_8_0_102-bin.sdk; });
+    dotnet_9 = recurseIntoAttrs (callPackage ./9 {});
+  };
+
 in
-{
-  inherit systemToDotnetRid;
-
-  combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) {};
-
-  dotnet_8 = recurseIntoAttrs (callPackage ./8 { bootstrapSdk = dotnet_8_0_102.sdk_8_0; });
-  dotnet_9 = recurseIntoAttrs (callPackage ./9 {});
-} // lib.optionalAttrs config.allowAliases {
-  # EOL
-  sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
-  sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
-  sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
-  sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
-  sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
-} // dotnet_6_0 // dotnet_7_0 // dotnet_8_0 // dotnet_9_0
+  pkgs // lib.optionalAttrs config.allowAliases (with pkgs; {
+    sdk_2_1 = throw "Dotnet SDK 2.1 is EOL";
+    sdk_2_2 = throw "Dotnet SDK 2.2 is EOL";
+    sdk_3_0 = throw "Dotnet SDK 3.0 is EOL";
+    sdk_3_1 = throw "Dotnet SDK 3.1 is EOL";
+    sdk_5_0 = throw "Dotnet SDK 5.0 is EOL";
+    aspnetcore_6_0 = dotnet_6-bin.aspnetcore;
+    aspnetcore_7_0 = dotnet_7-bin.aspnetcore;
+    aspnetcore_8_0 = dotnet_8-bin.aspnetcore;
+    runtime_6_0 = dotnet_6-bin.runtime;
+    runtime_7_0 = dotnet_7-bin.runtime;
+    runtime_8_0 = dotnet_8-bin.runtime;
+    sdk_6_0 = dotnet_6-bin.sdk;
+    sdk_7_0 = dotnet_7-bin.sdk;
+    sdk_8_0 = dotnet_8-bin.sdk;
+  })
diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 39ccfdf33b40..c2eb29cebd7a 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -339,7 +339,6 @@ Examples:
     major_minor=$(sed 's/^\([0-9]*\.[0-9]*\).*$/\1/' <<< "$sem_version")
     content=$(curl -sL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$major_minor"/releases.json)
     major_minor_patch=$([ "$patch_specified" == true ] && echo "$sem_version" || jq -r '."latest-sdk"' <<< "$content")
-    major_minor_underscore=${major_minor/./_}
 
     sdk_version=$major_minor_patch
     release_content=$(release "$content" "$sdk_version")
@@ -353,7 +352,7 @@ Examples:
             buildAspNetCore = { ... }: {}; \
             buildNetRuntime = { ... }: {}; \
             buildNetSdk = { version, ... }: version; \
-            }).sdk_${major_minor_underscore}" | jq -r)
+            }).sdk" | jq -r)
 
         if [[ "$current_version" == "$sdk_version" ]]; then
             echo "Nothing to update."
@@ -382,17 +381,17 @@ Examples:
 
 # v$channel_version ($support_phase)
 {
-  aspnetcore_$major_minor_underscore = buildAspNetCore {
+  aspnetcore = buildAspNetCore {
     version = \"${aspnetcore_version}\";
     $aspnetcore_sources
   };
 
-  runtime_$major_minor_underscore = buildNetRuntime {
+  runtime = buildNetRuntime {
     version = \"${runtime_version}\";
     $runtime_sources
   };
 
-  sdk_$major_minor_underscore = buildNetSdk {
+  sdk = buildNetSdk {
     version = \"${sdk_version}\";
     $sdk_sources
     packages = { fetchNuGet }: [
diff --git a/pkgs/development/compilers/dotnet/versions/6.0.nix b/pkgs/development/compilers/dotnet/versions/6.0.nix
index ec7fd8d7f997..6abdcd31fc5f 100644
--- a/pkgs/development/compilers/dotnet/versions/6.0.nix
+++ b/pkgs/development/compilers/dotnet/versions/6.0.nix
@@ -2,7 +2,7 @@
 
 # v6.0 (active)
 {
-  aspnetcore_6_0 = buildAspNetCore {
+  aspnetcore = buildAspNetCore {
     version = "6.0.27";
     srcs = {
       x86_64-linux = {
@@ -24,7 +24,7 @@
     };
   };
 
-  runtime_6_0 = buildNetRuntime {
+  runtime = buildNetRuntime {
     version = "6.0.27";
     srcs = {
       x86_64-linux = {
@@ -46,7 +46,7 @@
     };
   };
 
-  sdk_6_0 = buildNetSdk {
+  sdk = buildNetSdk {
     version = "6.0.419";
     srcs = {
       x86_64-linux = {
diff --git a/pkgs/development/compilers/dotnet/versions/7.0.nix b/pkgs/development/compilers/dotnet/versions/7.0.nix
index c16de5c33d9d..e84601ea2287 100644
--- a/pkgs/development/compilers/dotnet/versions/7.0.nix
+++ b/pkgs/development/compilers/dotnet/versions/7.0.nix
@@ -2,7 +2,7 @@
 
 # v7.0 (maintenance)
 {
-  aspnetcore_7_0 = buildAspNetCore {
+  aspnetcore = buildAspNetCore {
     version = "7.0.16";
     srcs = {
       x86_64-linux = {
@@ -24,7 +24,7 @@
     };
   };
 
-  runtime_7_0 = buildNetRuntime {
+  runtime = buildNetRuntime {
     version = "7.0.16";
     srcs = {
       x86_64-linux = {
@@ -46,7 +46,7 @@
     };
   };
 
-  sdk_7_0 = buildNetSdk {
+  sdk = buildNetSdk {
     version = "7.0.406";
     srcs = {
       x86_64-linux = {
diff --git a/pkgs/development/compilers/dotnet/versions/8.0.102.nix b/pkgs/development/compilers/dotnet/versions/8.0.102.nix
index 2cbba9f84f37..48ac903b3f7f 100644
--- a/pkgs/development/compilers/dotnet/versions/8.0.102.nix
+++ b/pkgs/development/compilers/dotnet/versions/8.0.102.nix
@@ -2,7 +2,7 @@
 
 # v8.0 (active)
 {
-  aspnetcore_8_0 = buildAspNetCore {
+  aspnetcore = buildAspNetCore {
     version = "8.0.2";
     srcs = {
       x86_64-linux = {
@@ -24,7 +24,7 @@
     };
   };
 
-  runtime_8_0 = buildNetRuntime {
+  runtime = buildNetRuntime {
     version = "8.0.2";
     srcs = {
       x86_64-linux = {
@@ -46,7 +46,7 @@
     };
   };
 
-  sdk_8_0 = buildNetSdk {
+  sdk = buildNetSdk {
     version = "8.0.102";
     srcs = {
       x86_64-linux = {
diff --git a/pkgs/development/compilers/dotnet/versions/8.0.nix b/pkgs/development/compilers/dotnet/versions/8.0.nix
index b0b4433cf7bc..d8edeed2c339 100644
--- a/pkgs/development/compilers/dotnet/versions/8.0.nix
+++ b/pkgs/development/compilers/dotnet/versions/8.0.nix
@@ -2,7 +2,7 @@
 
 # v8.0 (active)
 {
-  aspnetcore_8_0 = buildAspNetCore {
+  aspnetcore = buildAspNetCore {
     version = "8.0.2";
     srcs = {
       x86_64-linux = {
@@ -24,7 +24,7 @@
     };
   };
 
-  runtime_8_0 = buildNetRuntime {
+  runtime = buildNetRuntime {
     version = "8.0.2";
     srcs = {
       x86_64-linux = {
@@ -46,7 +46,7 @@
     };
   };
 
-  sdk_8_0 = buildNetSdk {
+  sdk = buildNetSdk {
     version = "8.0.201";
     srcs = {
       x86_64-linux = {
diff --git a/pkgs/development/compilers/dotnet/versions/9.0.nix b/pkgs/development/compilers/dotnet/versions/9.0.nix
index 530a7f65075c..b9db079db9e4 100644
--- a/pkgs/development/compilers/dotnet/versions/9.0.nix
+++ b/pkgs/development/compilers/dotnet/versions/9.0.nix
@@ -2,7 +2,7 @@
 
 # v9.0 (preview)
 {
-  aspnetcore_9_0 = buildAspNetCore {
+  aspnetcore = buildAspNetCore {
     version = "9.0.0-preview.1.24081.5";
     srcs = {
       x86_64-linux = {
@@ -24,7 +24,7 @@
     };
   };
 
-  runtime_9_0 = buildNetRuntime {
+  runtime = buildNetRuntime {
     version = "9.0.0-preview.1.24080.9";
     srcs = {
       x86_64-linux = {
@@ -46,7 +46,7 @@
     };
   };
 
-  sdk_9_0 = buildNetSdk {
+  sdk = buildNetSdk {
     version = "9.0.100-preview.1.24101.2";
     srcs = {
       x86_64-linux = {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e9ac017bf1b5..28f34bfaf2f1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1352,4 +1352,19 @@ mapAliases ({
     purple-facebook
     ;
 
+  dotnet-sdk_6 = dotnetCorePackages.sdk_6_0;
+  dotnet-sdk_7 = dotnetCorePackages.sdk_7_0;
+  dotnet-sdk_8 = dotnetCorePackages.sdk_8_0;
+
+  dotnet-runtime_6 = dotnetCorePackages.runtime_6_0;
+  dotnet-runtime_7 = dotnetCorePackages.runtime_7_0;
+  dotnet-runtime_8 = dotnetCorePackages.runtime_8_0;
+
+  dotnet-aspnetcore_6 = dotnetCorePackages.aspnetcore_6_0; dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0;
+  dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0;
+
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+  dotnet-runtime = dotnetCorePackages.runtime_6_0;
+  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_6_0;
+
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3a68d73ff4e..30f065f6d235 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -921,22 +921,6 @@ with pkgs;
 
   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
 
-  dotnet-sdk_6 = dotnetCorePackages.sdk_6_0;
-  dotnet-sdk_7 = dotnetCorePackages.sdk_7_0;
-  dotnet-sdk_8 = dotnetCorePackages.sdk_8_0;
-
-  dotnet-runtime_6 = dotnetCorePackages.runtime_6_0;
-  dotnet-runtime_7 = dotnetCorePackages.runtime_7_0;
-  dotnet-runtime_8 = dotnetCorePackages.runtime_8_0;
-
-  dotnet-aspnetcore_6 = dotnetCorePackages.aspnetcore_6_0;
-  dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0;
-  dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0;
-
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_6_0;
-
   buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
   nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { };
   mkNugetSource = callPackage ../build-support/dotnet/make-nuget-source { };
