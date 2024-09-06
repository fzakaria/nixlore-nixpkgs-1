From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.libagent: refactor
Date: Fri, 06 Sep 2024 16:24:37 +0000
Message-ID: <340133.patch.b7c311d3a5f6@nixpkgs.nixlore.dev>
In-Reply-To: <340133@nixpkgs.nixlore.dev>
References: <340133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340133/commits/b7c311d3a5f66cb2a564f7294ac8c551d3a9726d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch to pypa build
- enable tests
---
 .../python-modules/libagent/default.nix       | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
index a674782a7b8d..3422ae2ced2d 100644
--- a/pkgs/development/python-modules/libagent/default.nix
+++ b/pkgs/development/python-modules/libagent/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   bech32,
   buildPythonPackage,
+  setuptools,
   cryptography,
   ed25519,
   ecdsa,
@@ -11,7 +12,7 @@
   mnemonic,
   unidecode,
   mock,
-  pytest,
+  pytestCheckHook,
   backports-shutil-which,
   configargparse,
   python-daemon,
@@ -24,7 +25,7 @@
 buildPythonPackage rec {
   pname = "libagent";
   version = "0.15.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "romanz";
@@ -40,7 +41,9 @@ buildPythonPackage rec {
       --replace "'gpg-connect-agent'" "'${gnupg}/bin/gpg-connect-agent'"
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     unidecode
     backports-shutil-which
     configargparse
@@ -55,14 +58,17 @@ buildPythonPackage rec {
     cryptography
   ];
 
+  pythonImportsCheck = [ "libagent" ];
+
   nativeCheckInputs = [
     mock
-    pytest
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    py.test libagent/tests
-  '';
+  disabledTests = [
+    # test fails in sandbox
+    "test_get_agent_sock_path"
+  ];
 
   meta = with lib; {
     description = "Using hardware wallets as SSH/GPG agent";
