From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sshfs: 2024.4.1 -> 2024.6.0
Date: Tue, 03 Sep 2024 18:46:58 +0000
Message-ID: <339316.patch.a6c35527a6f1@nixpkgs.nixlore.dev>
In-Reply-To: <339316@nixpkgs.nixlore.dev>
References: <339316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339316/commits/a6c35527a6f18554685419a4e0058fb71b7bf4bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fsspec/sshfs/releases/tag/2024.6.0
---
 .../python-modules/sshfs/default.nix          | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index 300cba868c0c..5b101748cd4f 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -1,11 +1,12 @@
 {
-  stdenv,
   lib,
+  stdenv,
   asyncssh,
   bcrypt,
   buildPythonPackage,
   fetchFromGitHub,
   fsspec,
+  importlib-metadata,
   mock-ssh-server,
   pytest-asyncio,
   pytestCheckHook,
@@ -15,30 +16,39 @@
 
 buildPythonPackage rec {
   pname = "sshfs";
-  version = "2024.4.1";
+  version = "2024.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fsspec";
     repo = "sshfs";
     rev = "refs/tags/${version}";
-    hash = "sha256-qkEojf/3YBMoYbRt0Q93MJYXyL9AWR24AEe3/zdn58U=";
+    hash = "sha256-8Vut/JDLmWrTys8aaIBRbaWlvGCg6edaXmMCFxjGhag=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     asyncssh
-    bcrypt
     fsspec
   ];
 
+  optional-dependencies = {
+    bcrypt = [ asyncssh ] ++ asyncssh.optional-dependencies.bcrypt;
+    fido2 = [ asyncssh ] ++ asyncssh.optional-dependencies.fido2;
+    gssapi = [ asyncssh ] ++ asyncssh.optional-dependencies.gssapi;
+    libnacl = [ asyncssh ] ++ asyncssh.optional-dependencies.libnacl;
+    pkcs11 = [ asyncssh ] ++ asyncssh.optional-dependencies.python-pkcs11;
+    pyopenssl = [ asyncssh ] ++ asyncssh.optional-dependencies.pyopenssl;
+  };
+
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
+    importlib-metadata
     mock-ssh-server
     pytest-asyncio
     pytestCheckHook
