From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cpyparsing: 2.4.7.2.3.3 -> 2.4.7.2.4.0
Date: Fri, 23 Aug 2024 09:09:47 +0000
Message-ID: <336733.patch.a5d9dae50c56@nixpkgs.nixlore.dev>
In-Reply-To: <336733@nixpkgs.nixlore.dev>
References: <336733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336733/commits/a5d9dae50c560c2afffc7a7b254e2c250b3e6e57
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cpyparsing/default.nix            | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cpyparsing/default.nix b/pkgs/development/python-modules/cpyparsing/default.nix
index c2bb13f67bd5..aa83e9a434d0 100644
--- a/pkgs/development/python-modules/cpyparsing/default.nix
+++ b/pkgs/development/python-modules/cpyparsing/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   cython,
   pexpect,
   python,
@@ -11,16 +11,14 @@
 
 buildPythonPackage rec {
   pname = "cpyparsing";
-  version = "2.4.7.2.3.3";
+  version = "2.4.7.2.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchFromGitHub {
-    owner = "evhub";
-    repo = "cpyparsing";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Ob3aSxJXM/J1KQ2dwxew9fH3g2WVU2KI6lynDz31r+Y=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7j0vJicSrSUqZAExaH0bJZhRJ6XZui4SAPMBcWXy7n0=";
   };
 
   nativeBuildInputs = [
