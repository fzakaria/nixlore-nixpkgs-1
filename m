From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python313Packages.python-lsp-server: fix 3.13 tests
Date: Tue, 31 Dec 2024 13:43:03 +0000
Message-ID: <369668.patch.3e51ea925301@nixpkgs.nixlore.dev>
In-Reply-To: <369668@nixpkgs.nixlore.dev>
References: <369668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369668/commits/3e51ea9253014c989f4b6da2d49ea408fee6e51a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-lsp-server/default.nix     | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
index 3e64e48a5926..b90a0da80c24 100644
--- a/pkgs/development/python-modules/python-lsp-server/default.nix
+++ b/pkgs/development/python-modules/python-lsp-server/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   pythonOlder,
 
   # build-system
@@ -127,9 +128,14 @@ buildPythonPackage rec {
     "test_jedi_completion_with_fuzzy_enabled"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
+  preCheck =
+    ''
+      export HOME=$(mktemp -d);
+    ''
+    # https://github.com/python-lsp/python-lsp-server/issues/605
+    + lib.optionalString (pythonAtLeast "3.13") ''
+      substituteInPlace test/conftest.py --replace-fail logging.DEBUG logging.INFO
+    '';
 
   pythonImportsCheck = [
     "pylsp"
