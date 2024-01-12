From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.graphql-core: 3.2.3 -> 3.3.0a3
Date: Fri, 12 Jan 2024 22:07:47 +0000
Message-ID: <280597.patch.0030f0f7e3b1@nixpkgs.nixlore.dev>
In-Reply-To: <280597@nixpkgs.nixlore.dev>
References: <280597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280597/commits/0030f0f7e3b13cefb5d918edbd7f4faa51fca183
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/graphql-python/graphql-core/compare/refs/tags/v3.2.3...v3.3.0a3

Changelog: https://github.com/graphql-python/graphql-core/releases/tag/v3.3.0a3
---
 .../python-modules/graphql-core/default.nix   | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index 0d866a29bd28..280e36d348c8 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -6,22 +6,32 @@
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
+, poetry-core
+, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "graphql-core";
-  version = "3.2.3";
-  format = "setuptools";
+  version = "3.3.0a3";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "graphql-python";
-    repo = pname;
+    repo = "graphql-core";
     rev = "refs/tags/v${version}";
-    hash = "sha256-LtBbHA5r6/YNh2gKX0+NqQjrpKuMioyOYWT0R59SIL4=";
+    hash = "sha256-RX1oKiQ0q934yQJuTzP2+87bMTKUZeoFjooshFcXPJ8=";
   };
 
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = lib.optionals (pythonOlder "3.10") [
+    typing-extensions
+  ];
+
   nativeCheckInputs = [
     py
     pytest-asyncio
@@ -36,6 +46,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Port of graphql-js to Python";
     homepage = "https://github.com/graphql-python/graphql-core";
+    changelog = "https://github.com/graphql-python/graphql-core/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ kamadorueda ];
   };
