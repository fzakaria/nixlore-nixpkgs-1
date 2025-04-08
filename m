From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typing-extensions: 4.12.2 -> 4.13.1
Date: Tue, 08 Apr 2025 09:54:05 +0000
Message-ID: <397051.patch.6bc03f01b646@nixpkgs.nixlore.dev>
In-Reply-To: <397051@nixpkgs.nixlore.dev>
References: <397051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397051/commits/6bc03f01b6465f802bc09725f5e392a5714a7610
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typing-extensions/default.nix               | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
index 198326fe35c2..72573dd5e5bd 100644
--- a/pkgs/development/python-modules/typing-extensions/default.nix
+++ b/pkgs/development/python-modules/typing-extensions/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   flit-core,
   pythonOlder,
 
@@ -12,23 +12,20 @@
 
 buildPythonPackage rec {
   pname = "typing-extensions";
-  version = "4.12.2";
+  version = "4.13.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    pname = "typing_extensions";
-    inherit version;
-    hash = "sha256-Gn6tVcflWd1N7ohW46iLQSJav+HOjfV7fBORX+Eh/7g=";
+  src = fetchFromGitHub {
+    owner = "python";
+    repo = "typing_extensions";
+    rev = version;
+    hash = "sha256-L9sHwr2rCkw1jrfA1M0kifXl2jUlTZKdmwQx275/Ndk=";
   };
 
   nativeBuildInputs = [ flit-core ];
 
-  # Tests are not part of PyPI releases. GitHub source can't be used
-  # as it ends with an infinite recursion
-  doCheck = false;
-
   pythonImportsCheck = [ "typing_extensions" ];
 
   passthru.tests = {
