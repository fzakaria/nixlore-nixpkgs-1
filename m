From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] stdenv: improve diagnostics for unspliced-dependency check
Date: Tue, 23 Jan 2024 19:49:00 +0000
Message-ID: <283295.patch.2b5143fc8de3@nixpkgs.nixlore.dev>
In-Reply-To: <283295@nixpkgs.nixlore.dev>
References: <283295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283295/commits/2b5143fc8de37f5ad0f8187c421f37cedab69a73
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 53 ++++++++++++++++++++-----
 1 file changed, 43 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 453b395e02a9..cd1e82cf93fb 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -351,25 +351,58 @@ else let
   references = nativeBuildInputs ++ buildInputs
             ++ propagatedNativeBuildInputs ++ propagatedBuildInputs;
 
-  getSpliced = type: drv:
-    drv.__spliced or
-      (let approximate-pname = drv.pname or drv.name; in
+  getSpliced = type: dep:
+    dep.__spliced or
+      (let approximate-pname = dep.pname or dep.name; in
         assert
-          (drv?stdenv &&
-           drv.stdenv.buildPlatform != drv.stdenv.targetPlatform &&
+          (dep?stdenv &&
+           dep.stdenv.buildPlatform != dep.stdenv.targetPlatform &&
 
            # I can't test on Darwin, so let's just ignore it for now.
-           !drv.stdenv.buildPlatform.isDarwin &&
-           !drv.stdenv.hostPlatform.isDarwin &&
-           !drv.stdenv.targetPlatform.isDarwin &&
+           !dep.stdenv.buildPlatform.isDarwin &&
+           !dep.stdenv.hostPlatform.isDarwin &&
+           !dep.stdenv.targetPlatform.isDarwin &&
 
            !(list-of-shame ? ${approximate-pname})
           )
+
+            # Hi there!  If you're reading this, it's probably
+            # because the line below caused your PR to fail CI.
+            # Don't panic!  Most likely, what happened is that you
+            # used one of the following as a dependency:
+            #
+            # - `buildPackages.something`
+            # - `targetPackages.something`
+            # - `pkgs{Build,Host,Target}{Build,Host,Target}.something`
+            #
+            # You can't use those as dependencies (i.e. in a
+            # `buildInputs`, `nativeBuildInputs`, or
+            # `deps{Build,Host,Target}{Build,Host,Target}`
+            # attribute).  The reason is a bit obscure, but the fix
+            # is easy: just use `something` instead!  The explicit
+            # packagesets (the three bullet points above) are mainly
+            # for when you need to reference a package with string
+            # interpolation (e.g. "cat blah | ${buildPackages.jq}").
+            # For dependencies, you control which packageset is used
+            # by *which attribute you put the dependency in* -- if
+            # you put it in `depsBuildHost`, it will get pulled from
+            # `pkgsBuildHost`.
+            #
+            # Please take a moment to try to fix your PR.  If you
+            # can't get it fixed, ping @amjoseph-nixpkgs who can
+            # help you fix it.  If this is a crisis situation and
+            # the future of humanity depends on your PR passing CI
+            # pronto, you can mute the warning by adding your
+            # package's `pname` to the `list-of-shame` at the top of
+            # this file.  But please don't do that.
+            #
                -> lib.warn
                  ''derivation ${attrs.pname or "!!no pname!!"}:
                      unspliced ${type} dependency ${approximate-pname}
-                       build=${drv.stdenv.buildPlatform.config}
-                       target=${drv.stdenv.targetPlatform.config}
+                       build=${dep.stdenv.buildPlatform.config}
+                       host=${dep.stdenv.hostPlatform.config}
+                       target=${dep.stdenv.targetPlatform.config}
+                       For advice on fixing this, read the comment above the lib.warn that produced this message.
                  '' true;
         {});
 
