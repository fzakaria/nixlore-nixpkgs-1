From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantalaimon: fix breaking python 3.11 build
Date: Thu, 26 Oct 2023 22:09:46 +0000
Message-ID: <263657.patch.78b0a89ca079@nixpkgs.nixlore.dev>
In-Reply-To: <263657@nixpkgs.nixlore.dev>
References: <263657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263657/commits/78b0a89ca079a80ebe855e4b1ddd90250f42b857
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/pantalaimon/default.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
index dbe944d189b6..a8310fa33fc9 100644
--- a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
@@ -1,18 +1,14 @@
-{ lib, stdenv, buildPythonApplication, fetchFromGitHub, pythonOlder,
-  attrs, aiohttp, appdirs, click, keyring, logbook, peewee, janus,
-  prompt-toolkit, matrix-nio, dbus-python, pydbus, notify2, pygobject3,
-  setuptools, installShellFiles, nixosTests,
-
-  pytest, faker, pytest-aiohttp, aioresponses,
-
+{ lib, stdenv, python310Packages, fetchFromGitHub,
+  pythonOlder, pythonAtLeast, installShellFiles, nixosTests,
   enableDbusUi ? true
 }:
 
-buildPythonApplication rec {
+# Broken on Python 3.11 because of pydbus-0.6 (unmaintained)
+python310Packages.buildPythonApplication rec {
   pname = "pantalaimon";
   version = "0.10.5";
 
-  disabled = pythonOlder "3.6";
+  disabled = (pythonAtLeast "3.6") || (pythonOlder "3.11");
 
   # pypi tarball miss tests
   src = fetchFromGitHub {
@@ -22,7 +18,7 @@ buildPythonApplication rec {
     sha256 = "sha256-yMhE3wKRbFHoL0vdFR8gMkNU7Su4FHbAwKQYADaaWpk=";
   };
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs =  with python310Packages; [
     aiohttp
     appdirs
     attrs
@@ -43,7 +39,7 @@ buildPythonApplication rec {
       pydbus
   ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = with python310Packages; [
     pytest
     faker
     pytest-aiohttp
