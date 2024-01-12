From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] python311Packages.freebox-api: relax urllib3 constraint
Date: Fri, 12 Jan 2024 21:29:43 +0000
Message-ID: <280587.patch.c2c0bb756546@nixpkgs.nixlore.dev>
In-Reply-To: <280587@nixpkgs.nixlore.dev>
References: <280587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280587/commits/c2c0bb756546a1cb1fe24ac3a0d3b38555839bd6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking runtime dependencies for freebox_api-1.1.0-py3-none-any.whl
  - urllib3<2.0.0,>=1.26.6 not satisfied by version 2.1.0
---
 pkgs/development/python-modules/freebox-api/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/freebox-api/default.nix b/pkgs/development/python-modules/freebox-api/default.nix
index 950b2d4caee4..4758712f0fb4 100644
--- a/pkgs/development/python-modules/freebox-api/default.nix
+++ b/pkgs/development/python-modules/freebox-api/default.nix
@@ -5,6 +5,7 @@
 , poetry-core
 , pytestCheckHook
 , pythonOlder
+, pythonRelaxDepsHook
 , urllib3
 }:
 
@@ -24,6 +25,11 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "urllib3"
   ];
 
   propagatedBuildInputs = [
