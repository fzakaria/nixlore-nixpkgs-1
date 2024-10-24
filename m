From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gpapi: Fix build
Date: Thu, 24 Oct 2024 22:29:45 +0000
Message-ID: <351045.patch.83cdd624e425@nixpkgs.nixlore.dev>
In-Reply-To: <351045@nixpkgs.nixlore.dev>
References: <351045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351045/commits/83cdd624e425c034b25f7baf4eb654fade97e1b3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpapi/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/gpapi/default.nix b/pkgs/development/python-modules/gpapi/default.nix
index cd6ce736d2a6..a7e7ca5a3219 100644
--- a/pkgs/development/python-modules/gpapi/default.nix
+++ b/pkgs/development/python-modules/gpapi/default.nix
@@ -6,6 +6,7 @@
   protobuf,
   pycryptodome,
   requests,
+  protobuf_27,
 }:
 
 buildPythonPackage rec {
@@ -18,12 +19,25 @@ buildPythonPackage rec {
     sha256 = "0ampvsv97r3hy1cakif4kmyk1ynf3scbvh4fbk02x7xrxn4kl38w";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'PROTOC_EXEC = "protoc"' 'PROTOC_EXEC = "${lib.getExe protobuf_27}"'
+  '';
+
   # package doesn't contain unit tests
   # scripts in ./test require networking
   doCheck = false;
 
   pythonImportsCheck = [ "gpapi.googleplay" ];
 
+  preBuild = ''
+    export PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION="python"
+  '';
+
+  buildInputs = [
+    protobuf_27
+  ];
+
   propagatedBuildInputs = [
     cryptography
     protobuf
