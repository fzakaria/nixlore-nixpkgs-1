From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/55] python313Packages.renson-endura-delta: 1.7.1 -> 1.7.2
Date: Fri, 03 Jan 2025 14:30:16 +0000
Message-ID: <370625.patch.b8816259e6ef@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/b8816259e6efc3bba608fc2a70f15e01fc9290ba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub repository and user are gone. I manually audited all of the
code, because that seemed suspicious and could have put home-assistant
users at risk, but everything looked innocent.
---
 .../renson-endura-delta/default.nix              | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/renson-endura-delta/default.nix b/pkgs/development/python-modules/renson-endura-delta/default.nix
index 00f104055187..45aec971ed7e 100644
--- a/pkgs/development/python-modules/renson-endura-delta/default.nix
+++ b/pkgs/development/python-modules/renson-endura-delta/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -11,16 +11,16 @@
 
 buildPythonPackage rec {
   pname = "renson-endura-delta";
-  version = "1.7.1";
+  version = "1.7.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchFromGitHub {
-    owner = "jimmyd-be";
-    repo = "Renson-endura-delta-library";
-    tag = version;
-    hash = "sha256-ndk0qcRUWxUimNHg62UgeYK/MRKQd3e4JQDh9x8vFj8=";
+  # github repo is gone
+  src = fetchPypi {
+    pname = "renson_endura_delta";
+    inherit version;
+    hash = "sha256-bL4faNFh+ocNNspZCXE6/UZ4nH3mKkHSAEvwtN0xfoE=";
   };
 
   postPatch = ''
@@ -32,6 +32,8 @@ buildPythonPackage rec {
 
   dependencies = [ requests ];
 
+  doCheck = false; # no tests in sdist
+
   nativeCheckInputs = [
     pytestCheckHook
     requests-mock
