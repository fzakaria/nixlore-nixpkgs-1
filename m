From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.rollbar: fix build
Date: Sun, 09 Mar 2025 03:46:21 +0000
Message-ID: <388359.patch.6a5c5b0a3a36@nixpkgs.nixlore.dev>
In-Reply-To: <388359@nixpkgs.nixlore.dev>
References: <388359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388359/commits/6a5c5b0a3a36face006147de3c7f8514cbdb0a49
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rollbar/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rollbar/default.nix b/pkgs/development/python-modules/rollbar/default.nix
index a1dac6a1dd73..5a0ce83f9c3b 100644
--- a/pkgs/development/python-modules/rollbar/default.nix
+++ b/pkgs/development/python-modules/rollbar/default.nix
@@ -4,6 +4,7 @@
   blinker,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   httpx,
   mock,
   pytestCheckHook,
@@ -16,7 +17,7 @@
 buildPythonPackage rec {
   pname = "rollbar";
   version = "1.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -25,7 +26,9 @@ buildPythonPackage rec {
     hash = "sha256-A3OD/BqNooglfc2irLJrsoaRck56caZ5c1Z8MdR6kUo=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     six
   ];
