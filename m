From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] tests.dotnet: run the tests for every sdk version
Date: Wed, 15 Nov 2023 20:50:41 +0000
Message-ID: <267743.patch.8e065e606ec4@nixpkgs.nixlore.dev>
In-Reply-To: <267743@nixpkgs.nixlore.dev>
References: <267743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267743/commits/8e065e606ec4a27c258412e732ddcf7844df507a
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/dotnet/default.nix                  | 37 ++++++++++++++++---
 .../dotnet/project-references/default.nix     | 10 ++---
 .../dotnet/publish-ready-to-run/default.nix   |  8 ++--
 pkgs/test/dotnet/publish-trimmed/default.nix  |  7 +---
 pkgs/test/dotnet/simple-build/default.nix     |  8 ++--
 5 files changed, 44 insertions(+), 26 deletions(-)

diff --git a/pkgs/test/dotnet/default.nix b/pkgs/test/dotnet/default.nix
index 2a823cb3458c..b7b572b38369 100644
--- a/pkgs/test/dotnet/default.nix
+++ b/pkgs/test/dotnet/default.nix
@@ -1,8 +1,35 @@
-{ callPackage }:
+{ lib, callPackage, linkFarmFromDrvs, dotnetCorePackages }:
 
+let
+  inherit (dotnetCorePackages) sdk_6_0 sdk_7_0 sdk_8_0;
+
+  dotnetTest = { name, path, sdks }:
+    linkFarmFromDrvs name (lib.lists.map (sdk:
+      callPackage path {
+        dotnet-sdk = sdk;
+        TargetFramework = "net${lib.versions.majorMinor (lib.getVersion sdk)}";
+      }
+    ) (sdks));
+in
 {
-  simple-build = callPackage ./simple-build { };
-  project-references = callPackage ./project-references { };
-  publish-trimmed = callPackage ./publish-trimmed { };
-  publish-ready-to-run = callPackage ./publish-ready-to-run { };
+  simple-build = dotnetTest {
+    name = "simple-build";
+    path = ./simple-build;
+    sdks = [ sdk_6_0 sdk_7_0 sdk_8_0 ];
+  };
+  project-references = dotnetTest {
+    name = "project-references";
+    path = ./project-references;
+    sdks = [ sdk_6_0 sdk_7_0 sdk_8_0 ];
+  };
+  publish-trimmed = dotnetTest {
+    name = "publish-trimmed";
+    path = ./publish-trimmed;
+    sdks = [ sdk_6_0 sdk_7_0 sdk_8_0 ];
+  };
+  publish-ready-to-run = dotnetTest {
+    name = "publish-ready-to-run";
+    path = ./publish-ready-to-run;
+    sdks = [ sdk_6_0 sdk_7_0 sdk_8_0 ];
+  };
 }
diff --git a/pkgs/test/dotnet/project-references/default.nix b/pkgs/test/dotnet/project-references/default.nix
index f40b9196c209..2b1ad7ab35e2 100644
--- a/pkgs/test/dotnet/project-references/default.nix
+++ b/pkgs/test/dotnet/project-references/default.nix
@@ -4,6 +4,7 @@
 
 { lib
 , dotnet-sdk
+, TargetFramework
 , buildDotnetModule
 , runCommand
 }:
@@ -11,14 +12,10 @@
 let
   nugetDeps = ./nuget-deps.nix;
 
-  # Specify the TargetFramework via an environment variable so that we don't
-  # have to update the .csproj files when updating dotnet-sdk
-  TargetFramework = "net${lib.versions.majorMinor (lib.getVersion dotnet-sdk)}";
-
   library = buildDotnetModule {
     name = "project-references-test-library";
     src = ./library;
-    inherit nugetDeps TargetFramework;
+    inherit nugetDeps TargetFramework dotnet-sdk;
 
     packNupkg = true;
   };
@@ -26,7 +23,8 @@ let
   application = buildDotnetModule {
     name = "project-references-test-application";
     src = ./application;
-    inherit nugetDeps TargetFramework;
+    inherit nugetDeps TargetFramework dotnet-sdk;
+    dotnet-runtime = dotnet-sdk;
 
     projectReferences = [ library ];
   };
diff --git a/pkgs/test/dotnet/publish-ready-to-run/default.nix b/pkgs/test/dotnet/publish-ready-to-run/default.nix
index df325014d1e1..87796dd1c7d9 100644
--- a/pkgs/test/dotnet/publish-ready-to-run/default.nix
+++ b/pkgs/test/dotnet/publish-ready-to-run/default.nix
@@ -4,15 +4,12 @@
 
 { lib
 , dotnet-sdk
+, TargetFramework
 , buildDotnetModule
 , runCommand
 }:
 
 let
-  # Specify the TargetFramework via an environment variable so that we don't
-  # have to update the .csproj files when updating dotnet-sdk
-  TargetFramework = "net${lib.versions.majorMinor (lib.getVersion dotnet-sdk)}";
-
   application = buildDotnetModule {
     name = "publish-ready-to-run-test-application";
     src = ./application;
@@ -20,7 +17,8 @@ let
 
     projectFile = "application.csproj";
 
-    inherit TargetFramework;
+    inherit TargetFramework dotnet-sdk;
+    dotnet-runtime = dotnet-sdk;
   };
 in
 
diff --git a/pkgs/test/dotnet/publish-trimmed/default.nix b/pkgs/test/dotnet/publish-trimmed/default.nix
index d194b575151a..85b4d0f9ba1d 100644
--- a/pkgs/test/dotnet/publish-trimmed/default.nix
+++ b/pkgs/test/dotnet/publish-trimmed/default.nix
@@ -2,15 +2,12 @@
 
 { lib
 , dotnet-sdk
+, TargetFramework
 , buildDotnetModule
 , runCommand
 }:
 
 let
-  # Specify the TargetFramework via an environment variable so that we don't
-  # have to update the .csproj files when updating dotnet-sdk
-  TargetFramework = "net${lib.versions.majorMinor (lib.getVersion dotnet-sdk)}";
-
   application = buildDotnetModule {
     name = "publish-trimmed-test-application";
     src = ./application;
@@ -21,7 +18,7 @@ let
     # the PublishTrimmed property to avoid errors.
     selfContainedBuild = true;
 
-    inherit TargetFramework;
+    inherit TargetFramework dotnet-sdk;
   };
 in
 
diff --git a/pkgs/test/dotnet/simple-build/default.nix b/pkgs/test/dotnet/simple-build/default.nix
index 77d217d8f61c..262005042fa8 100644
--- a/pkgs/test/dotnet/simple-build/default.nix
+++ b/pkgs/test/dotnet/simple-build/default.nix
@@ -2,21 +2,19 @@
 
 { lib
 , dotnet-sdk
+, TargetFramework
 , buildDotnetModule
 , runCommand
 }:
 
 let
-  # Specify the TargetFramework via an environment variable so that we don't
-  # have to update the .csproj files when updating dotnet-sdk
-  TargetFramework = "net${lib.versions.majorMinor (lib.getVersion dotnet-sdk)}";
-
   application = buildDotnetModule {
     name = "simple-build-test-application";
     src = ./application;
     nugetDeps = ./nuget-deps.nix;
 
-    inherit TargetFramework;
+    inherit TargetFramework dotnet-sdk;
+    dotnet-runtime = dotnet-sdk;
   };
 in
 
