From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.blacken-docs: 1.15.0 -> 1.19.1
Date: Wed, 16 Apr 2025 05:28:51 +0000
Message-ID: <399072.patch.f0529548e8ad@nixpkgs.nixlore.dev>
In-Reply-To: <399072@nixpkgs.nixlore.dev>
References: <399072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399072/commits/f0529548e8ad6d4bb1d2944e9be1ac4a4f93f59d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adamchainz/blacken-docs/compare/1.15.0...1.19.1

Changelog: https://github.com/adamchainz/blacken-docs/blob/1.19.1/CHANGELOG.rst
---
 .../python-modules/blacken-docs/default.nix   | 24 +++++++------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/blacken-docs/default.nix b/pkgs/development/python-modules/blacken-docs/default.nix
index 7370471c2604..638d8e5f2260 100644
--- a/pkgs/development/python-modules/blacken-docs/default.nix
+++ b/pkgs/development/python-modules/blacken-docs/default.nix
@@ -9,34 +9,28 @@
 
 buildPythonPackage rec {
   pname = "blacken-docs";
-  version = "1.15.0";
+  version = "1.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adamchainz";
     repo = "blacken-docs";
-    rev = version;
-    hash = "sha256-3FGuFOAHCcybPwujWlh58NWtuF5CebaKTgBWgCGpSL8=";
+    tag = version;
+    hash = "sha256-cMnwOrkOma+su4CDheHRd484pG4GMSm+i/Xcus3E+m8=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [
-    black
-  ];
+  dependencies = [ black ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/adamchainz/blacken-docs";
     changelog = "https://github.com/adamchainz/blacken-docs/blob/${src.rev}/CHANGELOG.rst";
     description = "Run Black on Python code blocks in documentation files";
-    license = licenses.mit;
-    maintainers = with maintainers; [ l0b0 ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.l0b0 ];
     mainProgram = "blacken-docs";
   };
 }
