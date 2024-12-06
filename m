From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pyhanko: 0.25.1 -> 0.25.3
Date: Fri, 06 Dec 2024 00:48:41 +0000
Message-ID: <362257.patch.1046a972e479@nixpkgs.nixlore.dev>
In-Reply-To: <362257@nixpkgs.nixlore.dev>
References: <362257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362257/commits/1046a972e479fb7eb24871ea501a21b5a2e2f44b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MatthiasValvekens/pyHanko/compare/refs/tags/v0.25.1...v0.25.3

Changelog: https://github.com/MatthiasValvekens/pyHanko/blob/v0.25.3/docs/changelog.rst
(cherry picked from commit 18ceb0aadbc18e6d93b423ee94d22d9fb0738c80)
---
 pkgs/development/python-modules/pyhanko/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index cf46658aec26..48c2bd2a8812 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -39,18 +39,22 @@
 
 buildPythonPackage rec {
   pname = "pyhanko";
-  version = "0.25.1";
+  version = "0.25.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "pyHanko";
     rev = "refs/tags/v${version}";
-    hash = "sha256-keWAiqwaMZYh92B0mlR4+jjxBKLOAJ9Kgc0l0GiIQbc=";
+    hash = "sha256-HJkCQ5YDVr17gtY4PW89ep7GwFdP21/ruBEKm7j3+Qo=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "cryptography"
+  ];
+
   dependencies = [
     asn1crypto
     click
