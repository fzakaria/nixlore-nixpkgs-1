From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.bloodhound-py: refactor
Date: Sat, 13 Jan 2024 17:29:33 +0000
Message-ID: <280775.patch.e99e2ace74b2@nixpkgs.nixlore.dev>
In-Reply-To: <280775@nixpkgs.nixlore.dev>
References: <280775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280775/commits/e99e2ace74b21dbf213decff0eff0cdde0685aef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bloodhound-py/default.nix  | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bloodhound-py/default.nix b/pkgs/development/python-modules/bloodhound-py/default.nix
index f979ba8c7ddc..f1bdcd362ade 100644
--- a/pkgs/development/python-modules/bloodhound-py/default.nix
+++ b/pkgs/development/python-modules/bloodhound-py/default.nix
@@ -1,10 +1,17 @@
 { lib
+, buildPythonPackage
+, dnspython
 , fetchPypi
-, python3
+, impacket
+, ldap3
+, pycryptodome
+, setuptools
 }:
-python3.pkgs.buildPythonPackage rec {
+
+buildPythonPackage rec {
   pname = "bloodhound-py";
   version = "1.7.2";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
@@ -12,17 +19,26 @@ python3.pkgs.buildPythonPackage rec {
     hash = "sha256-USZU19dLppoq19+JMFtiojyJk6bj96nP2JQDq7JFkHM=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    dnspython
     impacket
     ldap3
-    dnspython
+    pycryptodome
   ];
 
-  # the package has no tests
+  # Module has no tests
   doCheck = false;
 
+  pythonImportsCheck = [
+    "bloodhound"
+  ];
+
   meta = with lib; {
-    description = "Python based ingestor for BloodHound, based on Impacket.";
+    description = "Python based ingestor for BloodHound, based on Impacket";
     homepage = "https://github.com/dirkjanm/BloodHound.py";
     license = licenses.mit;
     maintainers = with maintainers; [ exploitoverload ];
