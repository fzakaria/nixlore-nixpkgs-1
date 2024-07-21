From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.debugpy: disable tests for unmaintained pythons
Date: Sun, 21 Jul 2024 03:19:18 +0000
Message-ID: <328813.patch.e43be26ee83d@nixpkgs.nixlore.dev>
In-Reply-To: <328813@nixpkgs.nixlore.dev>
References: <328813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328813/commits/e43be26ee83d081c2440820095a7a7b72e207783
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/debugpy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
index 92f42bd90d64..13e26f7d452a 100644
--- a/pkgs/development/python-modules/debugpy/default.nix
+++ b/pkgs/development/python-modules/debugpy/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   pythonOlder,
+  pythonAtLeast,
   fetchFromGitHub,
   substituteAll,
   gdb,
@@ -92,6 +93,9 @@ buildPythonPackage rec {
         }
       )'';
 
+  # Disable tests for unmaintained versions of python
+  doCheck = pythonAtLeast "3.11";
+
   nativeCheckInputs = [
     ## Used to run the tests:
     pytestCheckHook
