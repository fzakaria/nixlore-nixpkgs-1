From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.libsoundtouch: refactor
Date: Fri, 18 Oct 2024 19:40:20 +0000
Message-ID: <349616.patch.f9f0265519f6@nixpkgs.nixlore.dev>
In-Reply-To: <349616@nixpkgs.nixlore.dev>
References: <349616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349616/commits/f9f0265519f6099b409a7a7e49c1e9dbd282118b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libsoundtouch/default.nix  | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/libsoundtouch/default.nix b/pkgs/development/python-modules/libsoundtouch/default.nix
index 77c0d00d0fed..fc26b3248404 100644
--- a/pkgs/development/python-modules/libsoundtouch/default.nix
+++ b/pkgs/development/python-modules/libsoundtouch/default.nix
@@ -2,28 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  enum-compat,
   requests,
   websocket-client,
   zeroconf,
   pytestCheckHook,
+  setuptools,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "libsoundtouch";
   version = "0.8.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "CharlesBlonde";
     repo = "libsoundtouch";
-    rev = version;
-    sha256 = "1wl2w5xfdkrv0qzsz084z2k6sycfyq62mqqgciycha3dywf2fvva";
+    rev = "refs/tags/${version}";
+    hash = "sha256-am8nHPdtKMh8ZA/jKgz2jnltpvgEga8/BjvP5nrhgvI=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'enum-compat>=0.0.2'," ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
-    enum-compat
     websocket-client
     zeroconf
   ];
@@ -36,9 +45,12 @@ buildPythonPackage rec {
     "test_snapshot_restore"
   ];
 
+  pythonImportsCheck = [ "libsoundtouch" ];
+
   meta = with lib; {
     description = "Bose Soundtouch Python library";
     homepage = "https://github.com/CharlesBlonde/libsoundtouch";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
