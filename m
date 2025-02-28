From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.python-openstackclient: 7.2.1 -> 7.4.0
Date: Fri, 28 Feb 2025 13:33:48 +0000
Message-ID: <385799.patch.d343afa12b56@nixpkgs.nixlore.dev>
In-Reply-To: <385799@nixpkgs.nixlore.dev>
References: <385799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385799/commits/d343afa12b56532903779dfe6fc64f34c1fbdbd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-openstackclient/default.nix  | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index 7e754f154968..28dff7ae2dfc 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -22,7 +22,6 @@
   python-watcherclient,
   python-zaqarclient,
   python-zunclient,
-  pythonOlder,
   requests-mock,
   requests,
   setuptools,
@@ -34,14 +33,13 @@
 
 buildPythonPackage rec {
   pname = "python-openstackclient";
-  version = "7.2.1";
+  version = "7.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-65q+VrUnJiRbmb37U5ps1RlsBSA5gJcDxlxpBJ5Eyjk=";
+    pname = "python_openstackclient";
+    inherit version;
+    hash = "sha256-6BfhGgHLK1FvvZnc5FwJnI5BxD0RuxHmZycDqDhEnZ8=";
   };
 
   build-system = [
