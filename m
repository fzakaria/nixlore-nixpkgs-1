From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.testcontainers: 4.8.0 -> 4.8.1
Date: Tue, 03 Sep 2024 10:08:51 +0000
Message-ID: <339224.patch.d45655d9e52e@nixpkgs.nixlore.dev>
In-Reply-To: <339224@nixpkgs.nixlore.dev>
References: <339224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339224/commits/d45655d9e52e297c8fa4999dd10a058e021016c8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/testcontainers/testcontainers-python/compare/refs/tags/testcontainers-v4.8.0...testcontainers-v4.8.1

Changelog: https://github.com/testcontainers/testcontainers-python/releases/tag/testcontainers-v4.8.1
---
 .../python-modules/testcontainers/default.nix       | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
index 4e0c517ca55e..e1ef6e67796a 100644
--- a/pkgs/development/python-modules/testcontainers/default.nix
+++ b/pkgs/development/python-modules/testcontainers/default.nix
@@ -1,27 +1,30 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
+
+  # build-system
   poetry-core,
+
+  # buildInputs
   deprecation,
   docker,
   wrapt,
+
+  # dependencies
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "testcontainers";
-  version = "4.8.0";
+  version = "4.8.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "testcontainers";
     repo = "testcontainers-python";
     rev = "refs/tags/testcontainers-v${version}";
-    hash = "sha256-4PYtWn3NqGYe4BrYTG/CwPAdPVFkdUyFuAxwGQvd6y8=";
+    hash = "sha256-UCT0AmpDWMiAeRuW4BadZl4cJFCQPDogHOSkTYi/tqM=";
   };
 
   postPatch = ''
