From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] p<thon312Packages.formencode: refactor
Date: Sun, 12 Jan 2025 11:59:55 +0000
Message-ID: <373164.patch.3c0f2224f33b@nixpkgs.nixlore.dev>
In-Reply-To: <373164@nixpkgs.nixlore.dev>
References: <373164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373164/commits/3c0f2224f33b9d5d08ef6d412722b4d10fd39ad5
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/formencode/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/formencode/default.nix b/pkgs/development/python-modules/formencode/default.nix
index 09a803e2c7f3..ab90f40faff4 100644
--- a/pkgs/development/python-modules/formencode/default.nix
+++ b/pkgs/development/python-modules/formencode/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  isPy27,
+  pythonOlder,
   fetchPypi,
   setuptools-scm,
   six,
@@ -14,9 +14,9 @@
 buildPythonPackage rec {
   pname = "formencode";
   version = "2.1.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = isPy27;
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "FormEncode";
