From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faiss: Fix missing phase hooks, set `make -j` correctly
Date: Sun, 16 Jun 2024 23:15:02 +0000
Message-ID: <320382.patch.57e1b9cbfdc4@nixpkgs.nixlore.dev>
In-Reply-To: <320382@nixpkgs.nixlore.dev>
References: <320382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320382/commits/57e1b9cbfdc4b3a50c749d342b1e66573aa0787f
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/faiss/default.nix  | 32 +++++++++++++------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index aedb240caadd..7aab0ba0f05a 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -101,26 +101,38 @@ stdenv.mkDerivation {
   # pip wheel->pip install commands copied over from opencv4
 
   buildPhase = ''
-    make -j faiss
-    make demo_ivfpq_indexing
-  '' + lib.optionalString pythonSupport ''
-    make -j swigfaiss
-    (cd faiss/python &&
-     python -m pip wheel --verbose --no-index --no-deps --no-clean --no-build-isolation --wheel-dir dist .)
+    runHook preBuild
+
+    make -j $NIX_BUILD_CORES faiss
+    make -j $NIX_BUILD_CORES demo_ivfpq_indexing
+    ${lib.optionalString pythonSupport ''
+      make -j swigfaiss
+      (cd faiss/python &&
+      python -m pip wheel --verbose --no-index --no-deps --no-clean --no-build-isolation --wheel-dir dist .)
+    ''}
+
+    runHook postBuild
   '';
 
   installPhase = ''
-    make install
+    runHook preInstall
+
+    make -j $NIX_BUILD_CORES install
     mkdir -p $demos/bin
     cp ./demos/demo_ivfpq_indexing $demos/bin/
-  '' + lib.optionalString pythonSupport ''
-    mkdir -p $out/${pythonPackages.python.sitePackages}
-    (cd faiss/python && python -m pip install dist/*.whl --no-index --no-warn-script-location --prefix="$out" --no-cache)
+    ${lib.optionalString pythonSupport ''
+      mkdir -p $out/${pythonPackages.python.sitePackages}
+      (cd faiss/python && python -m pip install dist/*.whl --no-index --no-warn-script-location --prefix="$out" --no-cache)
+    ''}
+
+    runHook postInstall
   '';
 
   fixupPhase = lib.optionalString (pythonSupport && cudaSupport) ''
+    runHook preFixup
     addOpenGLRunpath $out/${pythonPackages.python.sitePackages}/faiss/*.so
     addOpenGLRunpath $demos/bin/*
+    runHook postFixup
   '';
 
   # Need buildPythonPackage for this one
