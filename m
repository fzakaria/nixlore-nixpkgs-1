From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gpapi: refactor and modernize
Date: Thu, 24 Oct 2024 22:29:46 +0000
Message-ID: <351045.patch.59ec08c4fbe9@nixpkgs.nixlore.dev>
In-Reply-To: <351045@nixpkgs.nixlore.dev>
References: <351045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351045/commits/59ec08c4fbe96453703114484eef91c04ccd4dbf
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gpapi/default.nix          | 31 ++++++++++---------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/gpapi/default.nix b/pkgs/development/python-modules/gpapi/default.nix
index a7e7ca5a3219..9399e547a050 100644
--- a/pkgs/development/python-modules/gpapi/default.nix
+++ b/pkgs/development/python-modules/gpapi/default.nix
@@ -7,16 +7,17 @@
   pycryptodome,
   requests,
   protobuf_27,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   version = "0.4.4";
-  format = "setuptools";
   pname = "gpapi";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version pname;
-    sha256 = "0ampvsv97r3hy1cakif4kmyk1ynf3scbvh4fbk02x7xrxn4kl38w";
+    sha256 = "sha256-HA06ie25ny7AXI7AvZgezvowfZ3ExalY8HDkk7betyo=";
   };
 
   postPatch = ''
@@ -24,30 +25,32 @@ buildPythonPackage rec {
       --replace-fail 'PROTOC_EXEC = "protoc"' 'PROTOC_EXEC = "${lib.getExe protobuf_27}"'
   '';
 
-  # package doesn't contain unit tests
-  # scripts in ./test require networking
-  doCheck = false;
-
-  pythonImportsCheck = [ "gpapi.googleplay" ];
-
-  preBuild = ''
-    export PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION="python"
-  '';
+  build-system = [ setuptools ];
 
   buildInputs = [
     protobuf_27
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cryptography
     protobuf
     pycryptodome
     requests
   ];
 
-  meta = with lib; {
+  preBuild = ''
+    export PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION="python"
+  '';
+
+  # package doesn't contain unit tests
+  # scripts in ./test require networking
+  doCheck = false;
+
+  pythonImportsCheck = [ "gpapi.googleplay" ];
+
+  meta = {
     homepage = "https://github.com/NoMore201/googleplay-api";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     description = "Google Play Unofficial Python API";
     maintainers = [ ];
   };
