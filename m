From: "maximoffua" <maximoffua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 04 Dec 2023 23:50:40 +0000
Message-ID: <262789.c1839757258@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#issuecomment-1839757258
X-GitHub-Login: maximoffua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to get Flutter version working without `.git`: just fill out file `bin/cache/flutter.version.json`

```diff
diff --git a/pkgs/flutter/flutter.nix b/pkgs/flutter/flutter.nix
index 40aa090..69efe67 100644
--- a/pkgs/flutter/flutter.nix
+++ b/pkgs/flutter/flutter.nix
@@ -13,7 +13,6 @@
 , darwin
 , git
 , which
+, runCommand
 }:
 
 let
@@ -23,19 +22,6 @@ let
     inherit patches;
     inherit pubspecLockFile vendorHash depsListFile;
   };
+  formatTimestamp = format: (builtins.readFile (runCommand "timestamp" {} "echo -n `date '+${format}'` > $out"));
+  devToolsVersion = (builtins.fromJSON (builtins.readFile "${dart}/bin/resources/devtools/version.json")).version;
+  flutterVersion = {
+    inherit devToolsVersion;
+    flutterVersion = "${version}";
+    frameworkVersion = "${version}";
+    channel = "stable";
+    repositoryUrl = "https://github.com/flutter/flutter.git";
+    frameworkRevision = "nixpkgs000000000000000000000000000000000";
+    frameworkCommitDate = formatTimestamp "%Y-%m-%d %H:%M:%S";
+    engineRevision = "${engineVersion}";
+    dartSdkVersion = "${dart.version}";
+  };
 
   unwrapped =
     stdenv.mkDerivation {
@@ -65,10 +51,9 @@ let
         git init -b nixpkgs
         GIT_AUTHOR_NAME=Nixpkgs GIT_COMMITTER_NAME=Nixpkgs \
         GIT_AUTHOR_EMAIL= GIT_COMMITTER_EMAIL= \
+        GIT_AUTHOR_DATE='${formatTimestamp "%m/%d/%Y %H:%M:%S %z"}' \
+        GIT_COMMITTER_DATE='${formatTimestamp "%m/%d/%Y %H:%M:%S %z"}' \
-        GIT_AUTHOR_DATE='1/1/1970 00:00:00 +0000' GIT_COMMITTER_DATE='1/1/1970 00:00:00 +0000' \
           git commit --allow-empty -m "Initial commit"
         (. '${../../../build-support/fetchgit/deterministic-git}'; make_deterministic_repo .)
 
         mkdir -p bin/cache
 
@@ -84,7 +69,6 @@ let
         ln -s '${tools.dartDeps.packageConfig}' packages/flutter_tools/.dart_tool/package_config.json
 
         echo -n "${version}" > version
+        echo -n '${builtins.toJSON flutterVersion}' | tee bin/cache/flutter.version.json
       '';
 
       installPhase = ''
 ```

This is necessary, for any flutter project which specifies minimal SDK version.
