From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/top-level: fail more helpfully on forbidden dependencies
Date: Thu, 19 Oct 2023 11:47:28 +0000
Message-ID: <262047.patch.b7bb6be46fbc@nixpkgs.nixlore.dev>
In-Reply-To: <262047@nixpkgs.nixlore.dev>
References: <262047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262047/commits/b7bb6be46fbc032ee2f60c3ca93f3908f80565f9
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now use nix why-depends in a terribly hacky way to show the paths
from the non-overridden toplevel to each forbidden dependency.

Note that this does not take into account dependencies from the build
closure, even if these are brought in using
system.includeBuildDependencies. I'm not sure if that's desirable or
not.
---
 nixos/modules/system/activation/top-level.nix | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 1f9ad570db7d..8e66a3821eff 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -68,16 +68,23 @@ let
     else showWarnings config.warnings baseSystem;
 
   # Replace runtime dependencies
-  system = foldr ({ oldDependency, newDependency }: drv:
+  systemWithReplacedDependencies = foldr ({ oldDependency, newDependency }: drv:
       pkgs.replaceDependency { inherit oldDependency newDependency drv; }
     ) baseSystemAssertWarn config.system.replaceRuntimeDependencies;
 
-  systemWithBuildDeps = system.overrideAttrs (o: {
-    systemBuildClosure = pkgs.closureInfo { rootPaths = [ system.drvPath ]; };
-    buildCommand = o.buildCommand + ''
-      ln -sn $systemBuildClosure $out/build-closure
-    '';
-  });
+  system = systemWithReplacedDependencies.overrideAttrs (o:
+    lib.optionalAttrs config.system.includeBuildDependencies {
+      systemBuildClosure = pkgs.closureInfo { rootPaths = [ system.drvPath ]; };
+      buildCommand = o.buildCommand + ''
+        ln -sn $systemBuildClosure $out/build-closure
+      '';
+    } // lib.optionalAttrs (config.system.forbiddenDependenciesRegex != "") rec {
+      systemWithoutExtraDependencies = systemWithReplacedDependencies.overrideAttrs (_: { systemWithoutExtraDependencies = null; extraDependencies = []; closureInfo = null; });
+      closureInfo = pkgs.closureInfo { rootPaths = [
+        # override to avoid infinite recursion (and to allow using extraDependencies to add forbidden dependencies)
+        systemWithoutExtraDependencies
+      ]; };
+    });
 
 in
 
@@ -167,6 +174,8 @@ in
       description = lib.mdDoc ''
         A POSIX Extended Regular Expression that matches store paths that
         should not appear in the system closure, with the exception of {option}`system.extraDependencies`, which is not checked.
+
+        Similar to the disallowedRequisites field on derivations.
       '';
     };
 
@@ -293,7 +302,11 @@ in
         ''
           if [[ $forbiddenDependenciesRegex != "" && -n $closureInfo ]]; then
             if forbiddenPaths="$(grep -E -- "$forbiddenDependenciesRegex" $closureInfo/store-paths)"; then
-              echo -e "System closure $out contains the following disallowed paths:\n$forbiddenPaths"
+              ${config.nix.package}/bin/nix-store --load-db < $closureInfo/registration --store $PWD
+              echo "System depends on paths forbidden by system.forbiddenDependenciesRegex:"
+              for path in $forbiddenPaths; do
+                PAGER= ${config.nix.package}/bin/nix --offline --store $PWD why-depends --experimental-features nix-command $systemWithoutExtraDependencies $path
+              done
               exit 1
             fi
           fi
@@ -321,14 +334,9 @@ in
     }
     // lib.optionalAttrs (config.system.forbiddenDependenciesRegex != "") {
       inherit (config.system) forbiddenDependenciesRegex;
-      closureInfo = pkgs.closureInfo { rootPaths = [
-        # override to avoid  infinite recursion (and to allow using extraDependencies to add forbidden dependencies)
-        (config.system.build.toplevel.overrideAttrs (_: { extraDependencies = []; closureInfo = null; }))
-      ]; };
     };
 
-
-    system.build.toplevel = if config.system.includeBuildDependencies then systemWithBuildDeps else system;
+    system.build.toplevel = system;
 
   };
 
