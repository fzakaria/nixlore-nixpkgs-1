From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylddwrap: set `pyproject = true`
Date: Sat, 19 Apr 2025 10:34:24 +0000
Message-ID: <400032.patch.6ec96df49189@nixpkgs.nixlore.dev>
In-Reply-To: <400032@nixpkgs.nixlore.dev>
References: <400032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400032/commits/6ec96df49189b3ac8ab2743c248c15b2ffea269b
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylddwrap/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylddwrap/default.nix b/pkgs/development/python-modules/pylddwrap/default.nix
index cb68291f27e6..f4b4ea8ff7a5 100644
--- a/pkgs/development/python-modules/pylddwrap/default.nix
+++ b/pkgs/development/python-modules/pylddwrap/default.nix
@@ -7,18 +7,19 @@
   pytestCheckHook,
   pythonOlder,
   replaceVars,
+  setuptools,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "pylddwrap";
   version = "1.2.2";
-  format = "setuptools";
+  pyproject = true;
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "Parquery";
-    repo = pname;
+    repo = "pylddwrap";
     rev = "v${version}";
     hash = "sha256-Gm82VRu8GP52BohQzpMUJfh6q2tiUA2GJWOcG7ymGgg=";
   };
@@ -35,6 +36,8 @@ buildPythonPackage rec {
     rm -f $out/{LICENSE,README.rst,requirements.txt}
   '';
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     icontract
     typing-extensions
