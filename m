From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.cassandra-driver: drop nose dependency
Date: Mon, 29 Jul 2024 03:14:01 +0000
Message-ID: <330760.patch.8b9ab2355d9a@nixpkgs.nixlore.dev>
In-Reply-To: <330760@nixpkgs.nixlore.dev>
References: <330760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330760/commits/8b9ab2355d9ac6f63d04cb466b3c4aff55c20125
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cassandra-driver/default.nix   | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index c850c6a89dd0..db40d5e1a6d8 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -13,9 +13,7 @@
   libev,
   libredirect,
   mock,
-  nose,
   pytestCheckHook,
-  pythonOlder,
   pytz,
   pyyaml,
   scales,
@@ -29,8 +27,6 @@ buildPythonPackage rec {
   version = "3.29.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "datastax";
     repo = "python-driver";
@@ -41,9 +37,13 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.py \
       --replace 'geomet>=0.1,<0.3' 'geomet'
+    substituteInPlace tests/unit/test_response_future.py \
+      --replace-fail "assertRaisesRegexp" "assertRaisesRegex"
   '';
 
-  nativeBuildInputs = [ cython_0 ];
+  build-system = [
+    cython
+  ];
 
   buildInputs = [ libev ];
 
@@ -55,12 +55,13 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     mock
-    nose
     pytz
     pyyaml
     sure
   ] ++ lib.flatten (lib.attrValues passthru.optional-dependencies);
 
+  # This is used to determine the version of cython that can be used
+  CASS_DRIVER_ALLOWED_CYTHON_VERSION = cython.version;
   # Make /etc/protocols accessible to allow socket.getprotobyname('tcp') in sandbox,
   # also /etc/resolv.conf is referenced by some tests
   preCheck =
@@ -92,6 +93,8 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # requires puresasl
     "tests/unit/advanced/test_auth.py"
+    # Uses asyncore, which is deprecated in python 3.12+
+    "tests/unit/io/test_asyncorereactor.py"
   ];
 
   disabledTests = [
