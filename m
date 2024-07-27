From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_memray_1.11.0_=E2=86=92_1.13.4?=
Date: Sat, 27 Jul 2024 12:46:34 +0000
Message-ID: <330398.c2254140264@nixpkgs.nixlore.dev>
In-Reply-To: <330398@nixpkgs.nixlore.dev>
References: <330398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330398#issuecomment-2254140264
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When updating to 1.13.4`, there is a bunch of tests that aren't passing

```diff
+, fetchpatch2
 , libunwind
 , lz4
 , pkg-config
-, python3
+, elfutils
+, python311Packages
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python311Packages.buildPythonApplication rec {
   pname = "memray";
-  version = "1.11.0";
+  version = "1.13.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bloomberg";
     repo = "memray";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DaJ1Hhg7q4ckA5feUx0twOsmy28v5aBBCTUAkn43xAo=";
+    hash = "sha256-8ztnXNdsthoMvooWoJLKrB9yGHjkYhQ2jiwF3KujAnw=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/bloomberg/memray/commit/f6e4039a80ac57847956218bea6934c88208c1f7.patch?full_index=1";
+      hash = "sha256-mOWAc7l67cSVcyoySyOozmiDSoiEJg6FKyY95rvFTr0=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ];
@@ -25,18 +34,23 @@ python3.pkgs.buildPythonApplication rec {
   buildInputs = [
     libunwind
     lz4
-  ] ++ (with python3.pkgs; [
+    elfutils  # for `-ldebuginfod`
+  ] ++ (with python311Packages; [
     cython
   ]);
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = with python311Packages; [
+    pkgconfig
+    textual
     jinja2
     rich
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python311Packages; [
     ipython
     pytestCheckHook
+    pytest-textual-snapshot
+    pytest-cov # fix Unknown pytest.mark.no_cover
   ] ++ lib.optionals (pythonOlder "3.12") [
     greenlet
   ];
```
