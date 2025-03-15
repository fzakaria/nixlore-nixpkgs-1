From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tuf: 5.1.0 -> 6.0.0
Date: Sat, 15 Mar 2025 07:44:46 +0000
Message-ID: <390047.patch.ca795af05cb2@nixpkgs.nixlore.dev>
In-Reply-To: <390047@nixpkgs.nixlore.dev>
References: <390047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390047/commits/ca795af05cb29f448a6ec47cf5f1858696e64ca6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/theupdateframework/python-tuf/compare/refs/tags/v5.1.0...v6.0.0

Changelog: https://github.com/theupdateframework/python-tuf/blob/v6.0.0/docs/CHANGELOG.md
---
 pkgs/development/python-modules/tuf/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tuf/default.nix b/pkgs/development/python-modules/tuf/default.nix
index 2e36e0b3b56e..b6db5fe5dbb5 100644
--- a/pkgs/development/python-modules/tuf/default.nix
+++ b/pkgs/development/python-modules/tuf/default.nix
@@ -4,6 +4,7 @@
   ed25519,
   fetchFromGitHub,
   hatchling,
+  pytest-freezegun,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -12,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "tuf";
-  version = "5.1.0";
+  version = "6.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "theupdateframework";
     repo = "python-tuf";
     tag = "v${version}";
-    hash = "sha256-Qv9SH4ObC7bgPLd2Wu5XynBddlW6pycwLwaKhZ+l61k=";
+    hash = "sha256-CPbZOpUYi7MWKLMj7kwTsmEkxLCf4wU7IOCcbzMkPlU=";
   };
 
   build-system = [ hatchling ];
@@ -36,6 +37,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     ed25519
+    pytest-freezegun
     pytestCheckHook
   ];
 
