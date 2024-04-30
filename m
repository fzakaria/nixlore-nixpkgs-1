From: "Hannes" <33062605+HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] flutter: android support: WIP: prefetch gradlew - still have to tell gradlew not to download it
Date: Tue, 30 Apr 2024 12:45:54 +0000
Message-ID: <307983.patch.30f41f401bd9@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983/commits/30f41f401bd9719aa9e32d55b2bbbd9de71b97b2
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 51 +++++++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index d7b5aa33dd74..8ecf2441a328 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -151,9 +151,50 @@ let
       '';
     };
 
-    android = with builtins; let
+    android = with builtins; let 
+       readFileAsLines = path:
+        let
+          fileContents = readFile path;
+          lines = filter
+            (line: line != "")
+            (lib.splitString "\n" fileContents);
+        in
+        lines;
+      readEnvFile = path:
+        let
+          lines = readFileAsLines path;
+          keyValuePairs = builtins.map
+            (line: (
+              let
+                kv = lib.splitString "=" line;
+                name = builtins.elemAt kv 0;
+                value = builtins.elemAt kv 1;
+              in
+              { inherit name value; }
+            ))
+            lines;
+        in
+          listToAttrs keyValuePairs;
+
+        removeChar = str: ch:
+          let
+            # Convert the string to a list of characters
+            chars = lib.strings.stringToCharacters str;
+            # Filter out the character to be removed
+            filteredChars = lib.lists.filter (c: c != ch) chars;
+          in 
+            # Convert the list of characters back into a string
+            lib.strings.concatStringsSep "" filteredChars;
+
+      in let
         # androidOutputs = if args.buildTypes then args.buildTypes else [ "fat" "split" "bundle" ];
         outputTypeCheck = type : if (elem type (args.buildTypes or [ "fat" "split" "bundle" ])) then "true" else "false";
+        gradlezip = (args.gradle or (
+          builtins.fetchurl {
+            url =removeChar  (readEnvFile "${args.src}/android/gradle/wrapper/gradle-wrapper.properties").distributionUrl "\\";
+            sha256 = args.gradleHash or "";
+          }
+        ));
     in universal // {
 
       nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ [
@@ -182,6 +223,14 @@ let
 
       ];
 
+      #TODO: make gladlew now, that we already fetched the zip file, so it doesnt try to download anything
+      configurePhase = ''
+        runHook preConfigure
+        mkdir -p android/gradle/wrapper/dists/
+        cp -r ${gradlezip} android/gradle/wrapper/dists/
+        runHook postConfigure
+      '';
+
       dontDartBuild = true;
       buildPhase = universal.buildPhase or ''
         runHook preBuild
