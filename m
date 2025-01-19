From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.setupmeta: 3.6.0 -> 3.6.1
Date: Sun, 19 Jan 2025 10:35:17 +0000
Message-ID: <375011.patch.d2ad4d48f82d@nixpkgs.nixlore.dev>
In-Reply-To: <375011@nixpkgs.nixlore.dev>
References: <375011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375011/commits/d2ad4d48f82d408e3fd0d47ca32f6496b405a960
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: codrsquad/setupmeta@refs/tags/v3.6.0...v3.6.1
---
 .../python-modules/setupmeta/default.nix         | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/setupmeta/default.nix b/pkgs/development/python-modules/setupmeta/default.nix
index 8857565f461b..8b65a9f1eb4c 100644
--- a/pkgs/development/python-modules/setupmeta/default.nix
+++ b/pkgs/development/python-modules/setupmeta/default.nix
@@ -8,33 +8,29 @@
   pip,
   pytestCheckHook,
   pythonOlder,
-  setuptools-scm,
+  setuptools,
   six,
-  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "setupmeta";
-  version = "3.6.0";
-  format = "setuptools";
+  version = "3.6.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "codrsquad";
-    repo = pname;
+    repo = "setupmeta";
     tag = "v${version}";
-    hash = "sha256-OI7PU5LQ6w0iAbK7nsP+6RizsEWjKP9nec2J6n0xUhI=";
+    hash = "sha256-L8RDfcAa2Zhr6huFt0AmNt0Qzea2xNtCX1BIULsiQgA=";
   };
 
   preBuild = ''
     export PYGRADLE_PROJECT_VERSION=${version};
   '';
 
-  nativeBuildInputs = [
-    setuptools-scm
-    wheel
-  ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     git
