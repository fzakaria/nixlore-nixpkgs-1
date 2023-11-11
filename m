From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.zope-configuration: 4.4.1 -> 5.0
Date: Sat, 11 Nov 2023 18:16:56 +0000
Message-ID: <266888.patch.98b74e8ae768@nixpkgs.nixlore.dev>
In-Reply-To: <266888@nixpkgs.nixlore.dev>
References: <266888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266888/commits/98b74e8ae768e0e8d5df13966b591a225aeaacda
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.configuration/blob/5.0/CHANGES.rst
---
 .../python-modules/zope-configuration/default.nix          | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-configuration/default.nix b/pkgs/development/python-modules/zope-configuration/default.nix
index c3593f46146c..b1c6e027a36d 100644
--- a/pkgs/development/python-modules/zope-configuration/default.nix
+++ b/pkgs/development/python-modules/zope-configuration/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , setuptools
 , zope-i18nmessageid
 , zope_interface
@@ -13,13 +14,15 @@
 
 buildPythonPackage rec {
   pname = "zope-configuration";
-  version = "4.4.1";
+  version = "5.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     pname = "zope.configuration";
     inherit version;
-    hash = "sha256-giPqSvU5hmznqccwrH6xjlHRfrUVk6p3c7NZPI1tdgg=";
+    hash = "sha256-I0tKGMcfazub9rzyJSZLrgFJrGjeoHsHLw9pmkzsJuc=";
   };
 
   nativeBuildInputs = [
