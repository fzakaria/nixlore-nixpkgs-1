From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dotnet: fix web test on darwin
Date: Thu, 22 Feb 2024 19:17:00 +0000
Message-ID: <290684.patch.6f7eccf45071@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684/commits/6f7eccf45071b4c16a96d90632f031e68546ec93
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/common.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/common.nix b/pkgs/development/compilers/dotnet/common.nix
index 1111409a02c6..e26fd0e33770 100644
--- a/pkgs/development/compilers/dotnet/common.nix
+++ b/pkgs/development/compilers/dotnet/common.nix
@@ -50,13 +50,17 @@
           runtime ? finalAttrs.finalPackage,
           runInputs ? [],
           run ? null,
+          runAllowNetworking ? false,
         }:
         let
           sdk = finalAttrs.finalPackage;
           built = runCommand "dotnet-test-${name}" {
             buildInputs = [ sdk ];
             # make sure ICU works in a sandbox
-            propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
+            propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile + ''
+              (allow network-inbound (local ip))
+              (allow mach-lookup (global-name "com.apple.FSEvents"))
+            '';
           } (''
             HOME=$PWD/.home
             dotnet new nugetconfig
@@ -70,10 +74,16 @@
           if run == null
             then built
           else
-            runCommand "${built.name}-run" {
+            runCommand "${built.name}-run" ({
               src = built;
               nativeBuildInputs = [ built ] ++ runInputs;
-            } (lib.optionalString (runtime != null) ''
+            } // lib.optionalAttrs (stdenv.isDarwin && runAllowNetworking) {
+              sandboxProfile = ''
+                (allow network-inbound (local ip))
+                (allow mach-lookup (global-name "com.apple.FSEvents"))
+              '';
+              __darwinAllowLocalNetworking = true;
+            }) (lib.optionalString (runtime != null) ''
               # TODO: use runtime here
               export DOTNET_ROOT=${runtime}
             '' + run);
@@ -153,6 +163,7 @@
           EOF
           touch $out
         '';
+        runAllowNetworking = true;
       };
     } // args.passthru.tests or {};
   } // args.passthru or {};
