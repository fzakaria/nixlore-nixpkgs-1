From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.jina: init at 3.25.1
Date: Tue, 04 Jun 2024 15:49:56 +0000
Message-ID: <317230.patch.254ba4d059a5@nixpkgs.nixlore.dev>
In-Reply-To: <317230@nixpkgs.nixlore.dev>
References: <317230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317230/commits/254ba4d059a5f4c25a40fa0dc9f2a78dd8970c55
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jina/default.nix           | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jina/default.nix b/pkgs/development/python-modules/jina/default.nix
index d06bcaf4080b..55a1ac6eadeb 100644
--- a/pkgs/development/python-modules/jina/default.nix
+++ b/pkgs/development/python-modules/jina/default.nix
@@ -1,21 +1,35 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
+  wheel,
+   docarray, numpy, grpcio, protobuf, pyyaml
 }:
 buildPythonPackage rec {
   pname = "jina";
   version = "3.25.1";
   pyproject = true;
 
-  src = fetchPypi {
+  src = fetchFromGitHub {
     inherit pname version;
-    hash = "sha256-lb7nEZu0Wd7hUnkfuZdPbuy0vJ0kONZ1S1z1ZccF5gE=";
+    owner = "jina-ai";
+    repo = "jina";
+    rev = "v${version}";
+    hash = "sha256-VjxatPynuFdyux5zY3ixAhuafPAROL9GfzGLzfOOnko=";
   };
 
   nativeBuildInputs = [
     setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    docarray
+    numpy
+    grpcio
+    protobuf
+    pyyaml
   ];
 
   meta = with lib; {
