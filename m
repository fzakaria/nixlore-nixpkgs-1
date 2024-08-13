From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.flask-assets: fix tests
Date: Tue, 13 Aug 2024 21:43:19 +0000
Message-ID: <334483.patch.9a2141369940@nixpkgs.nixlore.dev>
In-Reply-To: <334483@nixpkgs.nixlore.dev>
References: <334483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334483/commits/9a2141369940ad318454b5ce83010ab60da77df8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-assets/default.nix   | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/flask-assets/default.nix b/pkgs/development/python-modules/flask-assets/default.nix
index 46e225783493..7ebfc34103f2 100644
--- a/pkgs/development/python-modules/flask-assets/default.nix
+++ b/pkgs/development/python-modules/flask-assets/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  fetchpatch2,
   setuptools,
   flask,
   webassets,
@@ -13,16 +14,25 @@ buildPythonPackage rec {
   version = "2.1.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "Flask-Assets";
-    inherit version;
-    hash = "sha256-+E1lMv/lnJ/zUoheh0D/TaJcC8+s2AXwqAaBXkQ1SBM=";
+  src = fetchFromGitHub {
+    owner = "miracle2k";
+    repo = "flask-assets";
+    rev = "refs/tags/${version}";
+    hash = "sha256-R6cFTT+r/i5j5/QQ+cCFmeuO7SNTiV1F+e0JTxwIUGY=";
   };
 
-  patchPhase = ''
-    substituteInPlace tests/test_integration.py --replace 'static_path=' 'static_url_path='
-    substituteInPlace tests/test_integration.py --replace "static_folder = '/'" "static_folder = '/x'"
-    substituteInPlace tests/test_integration.py --replace "'/foo'" "'/x/foo'"
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/miracle2k/flask-assets/commit/56e06dbb160c165e0289ac97496354786fe3f3fd.patch?full_index=1";
+      hash = "sha256-Feo7gHHmHtWRB+3XvlECdU4i5rpyjyKEYEUCuy24rf4=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/test_integration.py \
+      --replace-fail 'static_path=' 'static_url_path=' \
+      --replace-fail "static_folder = '/'" "static_folder = '/x'" \
+      --replace-fail "'/foo'" "'/x/foo'"
   '';
 
   nativeBuildInputs = [ setuptools ];
@@ -32,8 +42,6 @@ buildPythonPackage rec {
     webassets
   ];
 
-  doCheck = false; # tests are broken with webassets 2.0
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "flask_assets" ];
