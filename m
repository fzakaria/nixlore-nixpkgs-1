From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.librespot: add PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION
Date: Sat, 26 Oct 2024 10:20:58 +0000
Message-ID: <351410.patch.b785889db801@nixpkgs.nixlore.dev>
In-Reply-To: <351410@nixpkgs.nixlore.dev>
References: <351410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351410/commits/b785889db801ef34f2a300ff0e5f102a98b75a95
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librespot/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/librespot/default.nix b/pkgs/development/python-modules/librespot/default.nix
index 628f2ab1922f..865d63fd4dfa 100644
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
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "kokarare1212";
@@ -23,8 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-k9qVsxjRlUZ7vCBx00quiAR7S+YkfyoZiAKVnOOG4xM=";
   };
 
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
   pythonRelaxDeps = true;
 
+  build-system = [ setuptools ];
 
   propagatedBuildInputs = [
     defusedxml
