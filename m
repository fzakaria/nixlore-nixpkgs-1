From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.lazr-config: 3.0 -> 3.1
Date: Sat, 11 Jan 2025 08:00:07 +0000
Message-ID: <372858.patch.098e54e1d109@nixpkgs.nixlore.dev>
In-Reply-To: <372858@nixpkgs.nixlore.dev>
References: <372858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372858/commits/098e54e1d109c2bdab0a2f39443195deab9f3c07
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.launchpad.net/lazr.config/tree/NEWS.rst
---
 pkgs/development/python-modules/lazr/config.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/lazr/config.nix b/pkgs/development/python-modules/lazr/config.nix
index 1b5520b79b35..5530bf290155 100644
--- a/pkgs/development/python-modules/lazr/config.nix
+++ b/pkgs/development/python-modules/lazr/config.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchgit,
   setuptools,
   lazr-delegates,
   zope-interface,
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "lazr-config";
-  version = "3.0";
+  version = "3.1";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "lazr.config";
-    inherit version;
-    hash = "sha256-oU5PbMCa68HUCxdhWK6g7uIlLBQAO40O8LMcfFFMNkQ=";
+  src = fetchgit {
+    url = "https://git.launchpad.net/lazr.config";
+    rev = "3c659114e8e947fbd46954336f5577351d786de9";
+    hash = "sha256-eYJY4JRoqTMG4j1jyiYrI8xEKdJ+wQYVVU/6OqVIodk=";
   };
 
   nativeBuildInputs = [ setuptools ];
