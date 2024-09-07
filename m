From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.aiosmb: refactor
Date: Sat, 07 Sep 2024 19:30:54 +0000
Message-ID: <340357.patch.cbe8a341e733@nixpkgs.nixlore.dev>
In-Reply-To: <340357@nixpkgs.nixlore.dev>
References: <340357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340357/commits/cbe8a341e733001646f7da184495d682afc0d1be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosmb/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiosmb/default.nix b/pkgs/development/python-modules/aiosmb/default.nix
index 1bc3b554c7be..22b41376c464 100644
--- a/pkgs/development/python-modules/aiosmb/default.nix
+++ b/pkgs/development/python-modules/aiosmb/default.nix
@@ -10,6 +10,7 @@
   prompt-toolkit,
   pycryptodomex,
   pythonOlder,
+  setuptools,
   six,
   tqdm,
   winacl,
@@ -19,7 +20,7 @@
 buildPythonPackage rec {
   pname = "aiosmb";
   version = "0.4.11";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -28,7 +29,9 @@ buildPythonPackage rec {
     hash = "sha256-bWb1HtI1T3byBmE+rA1j83z9ntRL6figZZTUECRCc9c=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     asyauth
     asysocks
     colorama
@@ -51,7 +54,7 @@ buildPythonPackage rec {
     description = "Python SMB library";
     homepage = "https://github.com/skelsec/aiosmb";
     changelog = "https://github.com/skelsec/aiosmb/releases/tag/${version}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
