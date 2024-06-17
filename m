From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: Fix missing phase hooks, set `make -j` correctly
Date: Mon, 17 Jun 2024 00:47:22 +0000
Message-ID: <320382.r2121666807@nixpkgs.nixlore.dev>
In-Reply-To: <320382@nixpkgs.nixlore.dev>
References: <320382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320382#pullrequestreview-2121666807
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can use `buildFlags` to specify the build targets and then eliminate the `buildPhase` and then use `postBuild` to do the python only wheel build. likewise, in `installPhase` remove the call to `make` and move the contents to `postInstall` sans runHook.

suggested changes.diff
```diff
diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 7aab0ba0f05a..c2a380a2d65b 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -97,35 +97,27 @@ stdenv.mkDerivation {
     "-DCUDAToolkit_INCLUDE_DIR=${cudaJoined}/include"
   ];
 
+  buildFlags = [
+    "faiss"
+    "demo_ivfpq_indexing"
+  ] ++ lib.optionals pythonSupport [
+    "swigfaiss"
+  ];
 
   # pip wheel->pip install commands copied over from opencv4
 
-  buildPhase = ''
-    runHook preBuild
-
-    make -j $NIX_BUILD_CORES faiss
-    make -j $NIX_BUILD_CORES demo_ivfpq_indexing
-    ${lib.optionalString pythonSupport ''
-      make -j swigfaiss
-      (cd faiss/python &&
-      python -m pip wheel --verbose --no-index --no-deps --no-clean --no-build-isolation --wheel-dir dist .)
-    ''}
-
-    runHook postBuild
+  postBuild = lib.optionalString pythonSupport ''
+    (cd faiss/python &&
+     python -m pip wheel --verbose --no-index --no-deps --no-clean --no-build-isolation --wheel-dir dist .)
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    make -j $NIX_BUILD_CORES install
+  postInstall = ''
     mkdir -p $demos/bin
     cp ./demos/demo_ivfpq_indexing $demos/bin/
     ${lib.optionalString pythonSupport ''
       mkdir -p $out/${pythonPackages.python.sitePackages}
       (cd faiss/python && python -m pip install dist/*.whl --no-index --no-warn-script-location --prefix="$out" --no-cache)
     ''}
-
-    runHook postInstall
   '';
 
   fixupPhase = lib.optionalString (pythonSupport && cudaSupport) ''

```
