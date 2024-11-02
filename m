From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.librespot: add PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION
Date: Sat, 02 Nov 2024 08:48:14 +0000
Message-ID: <353068.patch.27e4702b3b9f@nixpkgs.nixlore.dev>
In-Reply-To: <353068@nixpkgs.nixlore.dev>
References: <353068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353068/commits/27e4702b3b9f692dce4b37752f83886b3ee41110
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librespot/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/librespot/default.nix b/pkgs/development/python-modules/librespot/default.nix
index 628f2ab1922f..642b67cdac31 100644
--- a/pkgs/development/python-modules/librespot/default.nix
+++ b/pkgs/development/python-modules/librespot/default.nix
@@ -6,7 +6,9 @@
   protobuf,
   pycryptodomex,
   pyogg,
+  pythonOlder,
   requests,
+  setuptools,
   websocket-client,
   zeroconf,
 }:
@@ -14,7 +16,9 @@
 buildPythonPackage rec {
   pname = "librespot";
   version = "0.0.9";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "kokarare1212";
@@ -23,10 +27,13 @@ buildPythonPackage rec {
     hash = "sha256-k9qVsxjRlUZ7vCBx00quiAR7S+YkfyoZiAKVnOOG4xM=";
   };
 
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
   pythonRelaxDeps = true;
 
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     defusedxml
     protobuf
     pycryptodomex
