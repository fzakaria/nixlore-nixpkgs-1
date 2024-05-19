From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] texlive.withPackages: refactor pkgList for easier handling
Date: Sun, 19 May 2024 17:40:35 +0000
Message-ID: <312945.patch.bd7f12dfc757@nixpkgs.nixlore.dev>
In-Reply-To: <312945@nixpkgs.nixlore.dev>
References: <312945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312945/commits/bd7f12dfc757d779a465765379e575fa56dd54a7
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/texlive/build-tex-env.nix | 60 +++++++++----------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 59577a2b3f6e..37b333df3d11 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -54,42 +54,42 @@ let
       in oldPkgLists.wrong ++ lib.concatMap toTLPkgSets oldPkgLists.right
     else ps;
 
+  ### resolve TeX dependencies
+  resolveTeXDeps = reqs:
+    let
+      # order of packages is irrelevant
+      packages = builtins.sort (a: b: a.pname < b.pname) (ensurePkgSets (reqs tl));
+      # resolve dependencies of the packages that affect the runtime
+      runtime = builtins.partition
+        (p: p.outputSpecified or false -> builtins.elem (p.tlOutputName or p.outputName) [ "out" "tex" "tlpkg" ])
+        packages;
+      keySet = p: {
+        key = ((p.name or "${p.pname}-${p.version}") + "-" + p.tlOutputName or p.outputName or "");
+        inherit p;
+        tlDeps = if p ? tlDeps then ensurePkgSets p.tlDeps else (p.requiredTeXPackages or (_: [ ]) tl);
+      };
+    in
+      builtins.catAttrs "p" (builtins.genericClosure {
+        startSet = map keySet runtime.right;
+        operator = p: map keySet p.tlDeps;
+      }) ++ runtime.wrong;
+
+  uniqueStrings = strings: builtins.catAttrs "key" (builtins.genericClosure {
+    startSet = map (key: { inherit key; }) strings;
+    operator = _: [ ];
+  });
+
   pkgList = rec {
-    # resolve dependencies of the packages that affect the runtime
-    all =
-      let
-        # order of packages is irrelevant
-        packages = builtins.sort (a: b: a.pname < b.pname) (ensurePkgSets (requiredTeXPackages tl));
-        runtime = builtins.partition
-          (p: p.outputSpecified or false -> builtins.elem (p.tlOutputName or p.outputName) [ "out" "tex" "tlpkg" ])
-          packages;
-        keySet = p: {
-          key = ((p.name or "${p.pname}-${p.version}") + "-" + p.tlOutputName or p.outputName or "");
-          inherit p;
-          tlDeps = if p ? tlDeps then ensurePkgSets p.tlDeps else (p.requiredTeXPackages or (_: [ ]) tl);
-        };
-      in
-      # texlive.combine: the wrapper already resolves all dependencies
-      if __fromCombineWrapper then requiredTeXPackages null else
-        builtins.catAttrs "p" (builtins.genericClosure {
-          startSet = map keySet runtime.right;
-          operator = p: map keySet p.tlDeps;
-        }) ++ runtime.wrong;
+    # texlive.combine: the wrapper already resolves all dependencies
+    all = if __fromCombineWrapper then requiredTeXPackages null else resolveTeXDeps requiredTeXPackages;
 
     # group the specified outputs
     specified = builtins.partition (p: p.outputSpecified or false) all;
     specifiedOutputs = lib.groupBy (p: p.tlOutputName or p.outputName) specified.right;
-    otherOutputNames = builtins.catAttrs "key" (builtins.genericClosure {
-      startSet = map (key: { inherit key; }) (lib.concatLists (builtins.catAttrs "outputs" specified.wrong));
-      operator = _: [ ];
-    });
+    otherOutputNames = uniqueStrings (lib.concatLists (builtins.catAttrs "outputs" specified.wrong));
     otherOutputs = lib.genAttrs otherOutputNames (n: builtins.catAttrs n specified.wrong);
-    outputsToInstall = builtins.catAttrs "key" (builtins.genericClosure {
-      startSet = map (key: { inherit key; })
-        ([ "out" ] ++ lib.optional (otherOutputs ? man) "man"
-          ++ lib.concatLists (builtins.catAttrs "outputsToInstall" (builtins.catAttrs "meta" specified.wrong)));
-      operator = _: [ ];
-    });
+    outputsToInstall = uniqueStrings ([ "out" ] ++ lib.optional (otherOutputs ? man) "man"
+      ++ lib.concatLists (builtins.catAttrs "outputsToInstall" (builtins.catAttrs "meta" specified.wrong)));
 
     # split binary and tlpkg from tex, texdoc, texsource
     bin = if __fromCombineWrapper
