From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] octodns: 1.4.0 -> 1.9.1
Date: Fri, 04 Oct 2024 22:37:09 +0000
Message-ID: <346537.patch.8c2c39098ea9@nixpkgs.nixlore.dev>
In-Reply-To: <346537@nixpkgs.nixlore.dev>
References: <346537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346537/commits/8c2c39098ea900c7537e47f91ed8ef50e348717b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octodns/octodns/compare/v1.4.0...v1.9.1
---
 pkgs/tools/networking/octodns/default.nix | 54 ++++++++++++-----------
 1 file changed, 29 insertions(+), 25 deletions(-)

diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
index f298e7f4f75e..0cfc80cef907 100644
--- a/pkgs/tools/networking/octodns/default.nix
+++ b/pkgs/tools/networking/octodns/default.nix
@@ -1,22 +1,23 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-, setuptools
-, pytestCheckHook
-, dnspython
-, fqdn
-, idna
-, natsort
-, python-dateutil
-, pyyaml
-, python
-, runCommand
+{
+  lib,
+  buildPythonPackage,
+  dnspython,
+  fetchFromGitHub,
+  fqdn,
+  idna,
+  natsort,
+  pytestCheckHook,
+  python-dateutil,
+  python3,
+  pythonOlder,
+  pyyaml,
+  runCommand,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "octodns";
-  version = "1.4.0";
+  version = "1.9.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,15 +25,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns";
-    rev = "v${version}";
-    hash = "sha256-l4JGodbUmFxHFeEaxgClEozHcbyYP0F2yj5gDqV88IA=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-5EKa5G1rX/BRMMpGd861qTaACa2tBgNrKX52uJPV+N8=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dnspython
     fqdn
     idna
@@ -47,12 +48,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "octodns" ];
 
-  passthru.withProviders = ps: let
-    pyEnv = python.withPackages ps;
-  in runCommand "octodns-with-providers" { } ''
-    mkdir -p $out/bin
-    ln -st $out/bin ${pyEnv}/bin/octodns-*
-  '';
+  passthru.withProviders =
+    ps:
+    let
+      pyEnv = python3.withPackages ps;
+    in
+    runCommand "octodns-with-providers" { } ''
+      mkdir -p $out/bin
+      ln -st $out/bin ${pyEnv}/bin/octodns-*
+    '';
 
   meta = with lib; {
     description = "Tools for managing DNS across multiple providers";
