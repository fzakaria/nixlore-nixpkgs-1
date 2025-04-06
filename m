From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.pylint-django: 2.6.1 -> 2.6.1-unstable-2025-11-09
Date: Sun, 06 Apr 2025 16:07:39 +0000
Message-ID: <396590.patch.794e77e0966f@nixpkgs.nixlore.dev>
In-Reply-To: <396590@nixpkgs.nixlore.dev>
References: <396590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396590/commits/794e77e0966fa9b8addc4612472e68898e43373f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast-forward for Django 5.2 support.
---
 .../development/python-modules/pylint-django/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pylint-django/default.nix b/pkgs/development/python-modules/pylint-django/default.nix
index 01aa04f0817a..f18ca729a808 100644
--- a/pkgs/development/python-modules/pylint-django/default.nix
+++ b/pkgs/development/python-modules/pylint-django/default.nix
@@ -9,21 +9,18 @@
   poetry-core,
   pylint-plugin-utils,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pylint-django";
-  version = "2.6.1";
+  version = "2.6.1-unstable-2025-11-09";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "pylint-django";
-    tag = "v${version}";
-    hash = "sha256-9b0Sbo6E036UmUmP/CVPrS9cxxKtkMMZtqJsI53g4sU=";
+    rev = "e40d785abbf26af0738c14247fb4ac0aa7265b24";
+    hash = "sha256-INQSQjubcwQwspaxevXQOF92L2K9WRLMLYsP18Ffhos=";
   };
 
   build-system = [ poetry-core ];
