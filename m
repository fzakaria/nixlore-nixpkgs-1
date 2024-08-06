From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] ssh-audit: 3.2.0 -> 3.3.0
Date: Tue, 06 Aug 2024 07:03:44 +0000
Message-ID: <332648.patch.a4a66deb5e8d@nixpkgs.nixlore.dev>
In-Reply-To: <332648@nixpkgs.nixlore.dev>
References: <332648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332648/commits/a4a66deb5e8d357f912f2095cc837fb1aeb0b004
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jtesta/ssh-audit/compare/refs/tags/v3.2.0...v3.3.0

Changelog: https://github.com/jtesta/ssh-audit/releases/tag/v3.3.0
---
 pkgs/tools/security/ssh-audit/default.nix | 39 ++++++++++++++---------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/security/ssh-audit/default.nix b/pkgs/tools/security/ssh-audit/default.nix
index ec12b6f4bde5..ffe76b156f27 100644
--- a/pkgs/tools/security/ssh-audit/default.nix
+++ b/pkgs/tools/security/ssh-audit/default.nix
@@ -1,31 +1,37 @@
-{ lib
-, fetchFromGitHub
-, installShellFiles
-, nixosTests
-, python3Packages
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  nixosTests,
+  python3Packages,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "ssh-audit";
-  version = "3.2.0";
-  format = "setuptools";
-  outputs = [ "out" "man" ];
+  version = "3.3.0";
+  pyproject = true;
+
+  outputs = [
+    "out"
+    "man"
+  ];
 
   src = fetchFromGitHub {
     owner = "jtesta";
-    repo = pname;
+    repo = "ssh-audit";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-g5h0A1BJqzOZaSVUxyi7IsCcrbto4+7+HpiVjFZy50Y=";
+    hash = "sha256-sjYKQpn37zH3xpuIiZAjCn0DyLqqoQDwuz7PKDfkeTM=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   nativeBuildInputs = [ installShellFiles ];
+
   postInstall = ''
     installManPage $src/ssh-audit.1
   '';
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
   passthru.tests = {
     inherit (nixosTests) ssh-audit;
@@ -33,11 +39,14 @@ python3Packages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Tool for ssh server auditing";
-    mainProgram = "ssh-audit";
     homepage = "https://github.com/jtesta/ssh-audit";
     changelog = "https://github.com/jtesta/ssh-audit/releases/tag/v${version}";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ tv SuperSandro2000 ];
+    maintainers = with maintainers; [
+      tv
+      SuperSandro2000
+    ];
+    mainProgram = "ssh-audit";
   };
 }
