From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.manimpango: switch to pypaBuildHook
Date: Sat, 14 Sep 2024 16:47:24 +0000
Message-ID: <341877.patch.fd1d12a791cd@nixpkgs.nixlore.dev>
In-Reply-To: <341877@nixpkgs.nixlore.dev>
References: <341877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341877/commits/fd1d12a791cdba5e8893f8734acad897ee596c56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/manimpango/default.nix       | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
index 7c285f8fff9a..d16c1dd29e6f 100644
--- a/pkgs/development/python-modules/manimpango/default.nix
+++ b/pkgs/development/python-modules/manimpango/default.nix
@@ -3,8 +3,8 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  python,
   pkg-config,
+  setuptools,
   pango,
   cython,
   AppKit,
@@ -15,7 +15,7 @@
 buildPythonPackage rec {
   pname = "manimpango";
   version = "0.6.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -30,19 +30,22 @@ buildPythonPackage rec {
 
   buildInputs = [ pango ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ AppKit ];
 
-  propagatedBuildInputs = [ cython ];
+  build-system = [
+    setuptools
+    cython
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  preCheck = ''
+    rm -r manimpango
+  '';
+
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace "--cov --no-cov-on-fail" ""
   '';
 
-  preBuild = ''
-    ${python.pythonOnBuildForHost.interpreter} setup.py build_ext --inplace
-  '';
-
   pythonImportsCheck = [ "manimpango" ];
 
   meta = with lib; {
