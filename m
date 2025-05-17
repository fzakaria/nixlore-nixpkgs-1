From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.entry-points-txt: refactor
Date: Sat, 17 May 2025 22:20:06 +0000
Message-ID: <408169.patch.f44713517359@nixpkgs.nixlore.dev>
In-Reply-To: <408169@nixpkgs.nixlore.dev>
References: <408169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408169/commits/f447135173596995e6b11f082a25bd8a76a1c19b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build https://hydra.nixos.org/build/297428192

(cherry picked from commit d961728d54677345725a6351bfa615be90950b36)
---
 .../entry-points-txt/default.nix              | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/entry-points-txt/default.nix b/pkgs/development/python-modules/entry-points-txt/default.nix
index f98f619e9d32..1d9287f13da9 100644
--- a/pkgs/development/python-modules/entry-points-txt/default.nix
+++ b/pkgs/development/python-modules/entry-points-txt/default.nix
@@ -1,28 +1,26 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
+  pythonOlder,
   pytestCheckHook,
   pytest-cov-stub,
-  pythonOlder,
-  setuptools,
+  hatchling,
+  fetchFromGitHub,
+  buildPythonPackage,
 }:
 
 buildPythonPackage rec {
   pname = "entry-points-txt";
   version = "0.2.1";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jwodder";
-    repo = pname;
+    repo = "entry-points-txt";
     tag = "v${version}";
     hash = "sha256-hIUXxBJ0XSB4FrNZJdofJ1gTTncILNq9Xh+iAV1CD0s=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [ hatchling ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -34,7 +32,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Read & write entry_points.txt files";
     homepage = "https://github.com/jwodder/entry-points-txt";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/wheelodex/entry-points-txt/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ ayazhafiz ];
   };
 }
