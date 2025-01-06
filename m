From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dotnet: extend tests to cover F# in addition to C#
Date: Mon, 06 Jan 2025 01:06:39 +0000
Message-ID: <371313.patch.98386a714524@nixpkgs.nixlore.dev>
In-Reply-To: <371313@nixpkgs.nixlore.dev>
References: <371313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371313/commits/98386a71452416ae3da5fe0c7ac0ffe5d5900fd6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e982e95b9a2f12bcc5d9cdb6a88de9f10ef02e1f)
---
 pkgs/development/compilers/dotnet/wrapper.nix | 208 ++++++++++--------
 1 file changed, 122 insertions(+), 86 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 90b520519f94..add81d1087c5 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -82,6 +82,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   postFixup = lib.optionalString (unwrapped ? man) ''
     ln -s ${unwrapped.man} "$man"
   '';
+
   passthru = unwrapped.passthru // {
     inherit unwrapped;
     tests =
@@ -91,6 +92,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             name,
             stdenv ? stdenvNoCC,
             template,
+            lang ? null,
             usePackageSource ? false,
             build,
             buildInputs ? [ ],
@@ -106,16 +108,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
               buildInputs = [ sdk ] ++ buildInputs ++ lib.optional (usePackageSource) sdk.packages;
               # make sure ICU works in a sandbox
               propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
-              unpackPhase = ''
-                mkdir test
-                cd test
-                dotnet new ${template} -o . --no-restore
-              '';
+              unpackPhase =
+                let
+                  unpackArgs =
+                    [ template ]
+                    ++ lib.optionals (lang != null) [
+                      "-lang"
+                      lang
+                    ];
+                in
+                ''
+                  mkdir test
+                  cd test
+                  dotnet new ${lib.escapeShellArgs unpackArgs} -o . --no-restore
+                '';
               buildPhase = build;
               dontPatchELF = true;
             };
           in
-          if run == null then
+          # older SDKs don't include an embedded FSharp.Core package
+          if lang == "F#" && lib.versionOlder sdk.version "6.0.400" then
+            null
+          else if run == null then
             built
           else
             runCommand "${built.name}-run"
@@ -142,61 +156,90 @@ stdenvNoCC.mkDerivation (finalAttrs: {
                 + run
               );
 
-        # Setting LANG to something other than 'C' forces the runtime to search
-        # for ICU, which will be required in most user environments.
-        checkConsoleOutput = command: ''
-          output="$(LANG=C.UTF-8 ${command})"
-          # yes, older SDKs omit the comma
-          [[ "$output" =~ Hello,?\ World! ]] && touch "$out"
-        '';
-      in
-      unwrapped.passthru.tests or { }
-      // {
-        version = testers.testVersion (
-          {
-            package = finalAttrs.finalPackage;
-          }
-          // lib.optionalAttrs (type != "sdk") {
-            command = "dotnet --info";
-          }
-        );
-      }
-      // lib.optionalAttrs (type == "sdk") (
-        {
-          console = mkDotnetTest {
-            name = "console";
-            template = "console";
-            build = checkConsoleOutput "dotnet run";
-          };
+        mkConsoleTests =
+          lang: suffix: output:
+          let
+            # Setting LANG to something other than 'C' forces the runtime to search
+            # for ICU, which will be required in most user environments.
+            checkConsoleOutput = command: ''
+              output="$(LANG=C.UTF-8 ${command})"
+              [[ "$output" =~ ${output} ]] && touch "$out"
+            '';
 
-          publish = mkDotnetTest {
-            name = "publish";
-            template = "console";
-            build = "dotnet publish -o $out/bin";
-            run = checkConsoleOutput "$src/bin/test";
-          };
+            mkConsoleTest =
+              { name, ... }@args:
+              mkDotnetTest (
+                args
+                // {
+                  name = "console-${name}-${suffix}";
+                  template = "console";
+                  inherit lang;
+                }
+              );
+          in
+          lib.recurseIntoAttrs {
+            run = mkConsoleTest {
+              name = "run";
+              build = checkConsoleOutput "dotnet run";
+            };
 
-          self-contained = mkDotnetTest {
-            name = "self-contained";
-            template = "console";
-            usePackageSource = true;
-            build = "dotnet publish --use-current-runtime --sc -o $out";
-            runtime = null;
-            run = checkConsoleOutput "$src/test";
-          };
+            publish = mkConsoleTest {
+              name = "publish";
+              build = "dotnet publish -o $out/bin";
+              run = checkConsoleOutput "$src/bin/test";
+            };
 
-          single-file = mkDotnetTest {
-            name = "single-file";
-            template = "console";
-            usePackageSource = true;
-            build = "dotnet publish --use-current-runtime -p:PublishSingleFile=true -o $out/bin";
-            runtime = null;
-            run = checkConsoleOutput "$src/bin/test";
+            self-contained = mkConsoleTest {
+              name = "self-contained";
+              usePackageSource = true;
+              build = "dotnet publish --use-current-runtime --sc -o $out";
+              runtime = null;
+              run = checkConsoleOutput "$src/test";
+            };
+
+            single-file = mkConsoleTest {
+              name = "single-file";
+              usePackageSource = true;
+              build = "dotnet publish --use-current-runtime -p:PublishSingleFile=true -o $out/bin";
+              runtime = null;
+              run = checkConsoleOutput "$src/bin/test";
+            };
+          }
+          // lib.optionalAttrs finalAttrs.finalPackage.hasILCompiler {
+            aot = mkConsoleTest {
+              name = "aot";
+              stdenv = if stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else stdenv;
+              usePackageSource = true;
+              buildInputs =
+                [
+                  zlib
+                ]
+                ++ lib.optional stdenv.hostPlatform.isDarwin (
+                  with darwin;
+                  with apple_sdk.frameworks;
+                  [
+                    swiftPackages.swift
+                    Foundation
+                    CryptoKit
+                    GSS
+                    ICU
+                  ]
+                );
+              build = ''
+                dotnet restore -p:PublishAot=true
+                dotnet publish -p:PublishAot=true -o $out/bin
+              '';
+              runtime = null;
+              run = checkConsoleOutput "$src/bin/test";
+            };
           };
 
-          web = mkDotnetTest {
-            name = "web";
+        mkWebTest =
+          lang: suffix:
+          mkDotnetTest {
+            name = "web-${suffix}";
             template = "web";
+            inherit lang;
             build = "dotnet publish -o $out/bin";
             runtime = finalAttrs.finalPackage.aspnetcore;
             runInputs = [
@@ -228,36 +271,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             '';
             runAllowNetworking = true;
           };
-        }
-        // lib.optionalAttrs finalAttrs.finalPackage.hasILCompiler {
-          aot = mkDotnetTest {
-            name = "aot";
-            stdenv = if stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else stdenv;
-            template = "console";
-            usePackageSource = true;
-            buildInputs =
-              [
-                zlib
-              ]
-              ++ lib.optional stdenv.hostPlatform.isDarwin (
-                with darwin;
-                with apple_sdk.frameworks;
-                [
-                  swiftPackages.swift
-                  Foundation
-                  CryptoKit
-                  GSS
-                  ICU
-                ]
-              );
-            build = ''
-              dotnet restore -p:PublishAot=true
-              dotnet publish -p:PublishAot=true -o $out/bin
-            '';
-            runtime = null;
-            run = checkConsoleOutput "$src/bin/test";
-          };
-        }
-      );
+      in
+      unwrapped.passthru.tests or { }
+      // {
+        version = testers.testVersion (
+          {
+            package = finalAttrs.finalPackage;
+          }
+          // lib.optionalAttrs (type != "sdk") {
+            command = "dotnet --info";
+          }
+        );
+      }
+      // lib.optionalAttrs (type == "sdk") ({
+        console = lib.recurseIntoAttrs {
+          # yes, older SDKs omit the comma
+          cs = mkConsoleTests "C#" "cs" "Hello,?\\ World!";
+          fs = mkConsoleTests "F#" "fs" "Hello\\ from\\ F#";
+        };
+
+        web = lib.recurseIntoAttrs {
+          cs = mkWebTest "C#" "cs";
+          fs = mkWebTest "F#" "fs";
+        };
+      });
   };
 })
