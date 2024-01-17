From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mpd2: refactor
Date: Wed, 17 Jan 2024 18:57:11 +0000
Message-ID: <281599.patch.754418d87015@nixpkgs.nixlore.dev>
In-Reply-To: <281599@nixpkgs.nixlore.dev>
References: <281599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281599/commits/754418d8701580c444ad36d0ddc6d1342cd80ec6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Mic92/python-mpd2/blob/v3.1.1/doc/changes.rst
---
 pkgs/development/python-modules/mpd2/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mpd2/default.nix b/pkgs/development/python-modules/mpd2/default.nix
index b7b9d7f69ed3..ce87b43c5fb0 100644
--- a/pkgs/development/python-modules/mpd2/default.nix
+++ b/pkgs/development/python-modules/mpd2/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
+, setuptools
 , twisted
 , unittestCheckHook
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "python-mpd2";
   version = "3.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -18,6 +19,10 @@ buildPythonPackage rec {
     hash = "sha256-S67DWEzEPtmUjVVZB5+vwmebBrKt4nPpCbNYJlSys/U=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   passthru.optional-dependencies = {
     twisted = [
       twisted
