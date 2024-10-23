From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.base58: refactor
Date: Wed, 23 Oct 2024 20:13:30 +0000
Message-ID: <350780.patch.a9df3a0f22a1@nixpkgs.nixlore.dev>
In-Reply-To: <350780@nixpkgs.nixlore.dev>
References: <350780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350780/commits/a9df3a0f22a12bd006f2efe1bdadaac1f3e7edd0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 pkgs/development/python-modules/base58/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
index f3eaa3b3e858..c3a615af3e08 100644
--- a/pkgs/development/python-modules/base58/default.nix
+++ b/pkgs/development/python-modules/base58/default.nix
@@ -5,19 +5,23 @@
   pyhamcrest,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "base58";
   version = "2.1.1";
-  format = "setuptools";
-  disabled = pythonOlder "3.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "c5d0cb3f5b6e81e8e35da5754388ddcc6d0d14b6c6a132cb93d69ed580a7278c";
+    hash = "sha256-xdDLP1tugejjXaV1Q4jdzG0NFLbGoTLLk9ae1YCnJ4w=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pyhamcrest
     pytestCheckHook
@@ -33,9 +37,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Base58 and Base58Check implementation";
-    mainProgram = "base58";
     homepage = "https://github.com/keis/base58";
+    changelog = "https://github.com/keis/base58/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ nyanloutre ];
+    mainProgram = "base58";
   };
 }
