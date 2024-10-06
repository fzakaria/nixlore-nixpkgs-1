From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.plotly: 5.23.0 -> 5.24.0 and some TLC
Date: Sun, 06 Oct 2024 02:16:54 +0000
Message-ID: <341141.c2395262910@nixpkgs.nixlore.dev>
In-Reply-To: <341141@nixpkgs.nixlore.dev>
References: <341141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341141#issuecomment-2395262910
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to enable the checkPhase, please make sure it actually runs the tests. I enabled pytest and ran through a couple of the errors, but there are lots more to figure out :)

```patch
diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 0ca2cc6c08a0..e94ce037258c 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -6,6 +6,20 @@
   packaging,
   tenacity,
   kaleido,
+  pytestCheckHook,
+  pandas,
+  requests,
+  matplotlib,
+  xarray,
+  pillow,
+  scipy,
+  psutil,
+  statsmodels,
+  ipython,
+  which,
+  orca,
+  nbformat,
+  scikit-image,
 }:

 buildPythonPackage rec {
@@ -20,9 +34,9 @@ buildPythonPackage rec {
     hash = "sha256-frSUybQxst4wG8g8U43Nay9dYCUXuR3dBealwPVyFdI=";
   };

-  postPatch = ''
-    cd packages/python/plotly
+  sourceRoot = "${src.name}/packages/python/plotly";

+  postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "\"jupyterlab~=3.0;python_version>='3.6'\"," ""
   '';
@@ -37,6 +51,23 @@ buildPythonPackage rec {
     kaleido
   ];

+  nativeCheckInputs = [
+    pytestCheckHook
+    pandas
+    requests
+    matplotlib
+    xarray
+    pillow
+    scipy
+    psutil
+    statsmodels
+    ipython
+    which
+    orca
+    nbformat
+    scikit-image
+  ];
+
   pythonImportsCheck = [ "plotly" ];

   meta = {
```
