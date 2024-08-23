From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flutterPackages-source.v3_24: disable test building when checks are disabled
Date: Fri, 23 Aug 2024 00:09:53 +0000
Message-ID: <336650.patch.bf4565a7fcd2@nixpkgs.nixlore.dev>
In-Reply-To: <336650@nixpkgs.nixlore.dev>
References: <336650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336650/commits/bf4565a7fcd267f714d0377ed506a9a3ebc67f58
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/engine/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index 62ec4c6876de..443db6af3680 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -258,7 +258,9 @@ stdenv.mkDerivation (finalAttrs: {
       "--linux-cpu ${constants.alt-arch}"
     ]
     ++ lib.optional (!isOptimized) "--unoptimized"
-    ++ lib.optional (runtimeMode == "debug") "--no-stripped";
+    ++ lib.optional (runtimeMode == "debug") "--no-stripped"
+    ++ lib.optional finalAttrs.doCheck "--enable-unittests"
+    ++ lib.optional (!finalAttrs.doCheck) "--no-enable-unittests";
 
   # NOTE: Once https://github.com/flutter/flutter/issues/127606 is fixed, use "--no-prebuilt-dart-sdk"
   configurePhase =
@@ -305,10 +307,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     rm -rf $out/out/$outName/{obj,gen,exe.unstripped,lib.unstripped,zip_archives}
-    rm $out/out/$outName/{args.gn,build.ninja,build.ninja.d,compile_commands.json,display_list_rendertests,flutter_tester,toolchain.ninja}
+    rm $out/out/$outName/{args.gn,build.ninja,build.ninja.d,compile_commands.json,toolchain.ninja}
     find $out/out/$outName -name '*_unittests' -delete
     find $out/out/$outName -name '*_benchmarks' -delete
-
+  '' + lib.optionalString (finalAttrs.doCheck) ''
+    rm $out/out/$outName/{display_list_rendertests,flutter_tester}
+  '' + ''
     runHook postInstall
   '';
 
