From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dotnet: use source-built runtime in hybrid SDKs
Date: Wed, 12 Feb 2025 15:25:06 +0000
Message-ID: <381484.patch.e052beef878e@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484/commits/e052beef878e79264ea61c1ab9d6b6a4d071568d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/default.nix | 93 ++++++++++++++-----
 1 file changed, 69 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 2d246642b8f6..02f1f411cb5f 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -11,6 +11,7 @@
   recurseIntoAttrs,
   generateSplicesForMkScope,
   makeScopeWithSplicing',
+  stdenvNoCC,
 }:
 
 let
@@ -89,39 +90,83 @@ let
       }
     );
   };
+
+  # combine an SDK with the runtime/packages from a base SDK
+  combineSdk =
+    base: overlay:
+    if (overlay.runtime.version != base.runtime.version) then
+      throw "combineSdk: unable to combine ${overlay.name} with ${base.name} because runtime versions don't match (${overlay.runtime.version} != ${base.runtime.version})"
+    else
+      pkgs.callPackage ./wrapper.nix { } "sdk" (
+        (pkgs.combinePackages [
+          base.runtime
+          base.aspnetcore
+          (overlay.overrideAttrs (old: {
+            passthru = old.passthru // {
+              inherit (base)
+                packages
+                targetPackages
+                ;
+            };
+          }))
+        ]).unwrapped.overrideAttrs
+          (old: {
+            name = overlay.unwrapped.name;
+            # resolve symlinks so DOTNET_ROOT is self-contained
+            postBuild =
+              ''
+                mv "$out"/share/dotnet{,~}
+                cp -Lr "$out"/share/dotnet{~,}
+                rm -r "$out"/share/dotnet~
+              ''
+              + old.postBuild;
+            passthru =
+              old.passthru
+              // (
+                let
+                  # if only overlay has a working ILCompiler, use it
+                  hostRid = pkgs.systemToDotnetRid base.stdenv.hostPlatform.system;
+                  hasILCompiler = base.hasILCompiler || overlay.hasILCompiler;
+                  packageName = "runtime.${hostRid}.Microsoft.DotNet.ILCompiler";
+                  packages =
+                    if !base.hasILCompiler && overlay.hasILCompiler then
+                      lib.filter (x: x.pname != packageName) base.packages
+                      ++ lib.filter (x: x.pname == packageName) overlay.packages
+                    else
+                      base.packages;
+                in
+                {
+                  inherit hasILCompiler packages;
+                  inherit (base)
+                    targetPackages
+                    runtime
+                    aspnetcore
+                    ;
+                  inherit (overlay.unwrapped)
+                    pname
+                    version
+                    ;
+                }
+              );
+          })
+      );
+
 in
 pkgs
 // rec {
   # use binary SDK here to avoid downgrading feature band
   sdk_8_0_1xx = if !pkgs.dotnet_8.vmr.meta.broken then pkgs.dotnet_8.sdk else pkgs.sdk_8_0_1xx-bin;
+  sdk_9_0_1xx = if !pkgs.dotnet_9.vmr.meta.broken then pkgs.dotnet_9.sdk else pkgs.sdk_9_0_1xx-bin;
   # source-built SDK only exists for _1xx feature band
-  sdk_8_0_4xx = pkgs.callPackage ./wrapper.nix { } "sdk" (
-    pkgs.sdk_8_0_4xx-bin.unwrapped.overrideAttrs (old: {
-      passthru =
-        old.passthru
-        // {
-          inherit (sdk_8_0_1xx)
-            runtime
-            aspnetcore
-            ;
-        }
-        # We can't use the source-built packages until ilcompiler is fixed (see vmr.nix)
-        // lib.optionalAttrs sdk_8_0_1xx.hasILCompiler {
-          inherit (sdk_8_0_1xx)
-            packages
-            targetPackages
-            ;
-        };
-    })
-  );
+  # https://github.com/dotnet/source-build/issues/3667
+  sdk_8_0_3xx = combineSdk sdk_8_0_1xx pkgs.sdk_8_0_3xx-bin;
+  sdk_8_0_4xx = combineSdk sdk_8_0_1xx pkgs.sdk_8_0_4xx-bin;
   sdk_8_0 = sdk_8_0_4xx;
+  sdk_9_0 = sdk_9_0_1xx;
   sdk_8_0-source = sdk_8_0_1xx;
+  sdk_9_0-source = sdk_9_0_1xx;
   runtime_8_0 = sdk_8_0.runtime;
-  aspnetcore_8_0 = sdk_8_0.aspnetcore;
-}
-// rec {
-  sdk_9_0_1xx = if !pkgs.dotnet_9.vmr.meta.broken then pkgs.dotnet_9.sdk else pkgs.sdk_9_0_1xx-bin;
-  sdk_9_0 = sdk_9_0_1xx;
   runtime_9_0 = sdk_9_0.runtime;
+  aspnetcore_8_0 = sdk_8_0.aspnetcore;
   aspnetcore_9_0 = sdk_9_0.aspnetcore;
 }
