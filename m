From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python313Packages.netapp-ontap: cleanup dependencies, update homepage
Date: Mon, 10 Feb 2025 14:15:48 +0000
Message-ID: <380908.patch.b22a08744b28@nixpkgs.nixlore.dev>
In-Reply-To: <380908@nixpkgs.nixlore.dev>
References: <380908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380908/commits/b22a08744b284084181fe6170c73369a3d2f73c6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netapp-ontap/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/netapp-ontap/default.nix b/pkgs/development/python-modules/netapp-ontap/default.nix
index af38e04ce87e..f4d2e29a2396 100644
--- a/pkgs/development/python-modules/netapp-ontap/default.nix
+++ b/pkgs/development/python-modules/netapp-ontap/default.nix
@@ -1,11 +1,9 @@
 {
   lib,
   buildPythonPackage,
-  cliche,
   fetchPypi,
   marshmallow,
   pythonOlder,
-  recline,
   requests,
   requests-toolbelt,
   setuptools,
@@ -32,9 +30,6 @@ buildPythonPackage rec {
     requests
     requests-toolbelt
     urllib3
-    # required for cli
-    cliche
-    recline
   ];
 
   # No tests in sdist and no other download available
@@ -44,7 +39,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Library for working with ONTAP's REST APIs simply in Python";
-    homepage = "https://devnet.netapp.com/restapi.php";
+    homepage = "https://library.netapp.com/ecmdocs/ECMLP3331665/html/index.html";
     license = licenses.bsd3;
     maintainers = with maintainers; [ SuperSandro2000 ];
     mainProgram = "ontap-cli";
