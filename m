From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.blackjax: 1.2.2 -> 1.2.3
Date: Sat, 10 Aug 2024 08:55:15 +0000
Message-ID: <333635.patch.b044544e0ac5@nixpkgs.nixlore.dev>
In-Reply-To: <333635@nixpkgs.nixlore.dev>
References: <333635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333635/commits/b044544e0ac521c362f4e46d1354ac54496acea6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/blackjax-devs/blackjax/compare/refs/tags/1.2.2...1.2.3

Changelog: https://github.com/blackjax-devs/blackjax/releases/tag/1.2.3
---
 .../python-modules/blackjax/default.nix         | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
index fa4ef1b19f06..9f7917738665 100644
--- a/pkgs/development/python-modules/blackjax/default.nix
+++ b/pkgs/development/python-modules/blackjax/default.nix
@@ -1,23 +1,30 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  pytest-xdist,
-  pytestCheckHook,
+
+  # build-system
   setuptools-scm,
+
+  # dependencies
   fastprogress,
   jax,
   jaxlib,
   jaxopt,
   optax,
   typing-extensions,
+
+  # checks
+  pytestCheckHook,
+  pytest-xdist,
+
+  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "blackjax";
-  version = "1.2.2";
+  version = "1.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +33,7 @@ buildPythonPackage rec {
     owner = "blackjax-devs";
     repo = "blackjax";
     rev = "refs/tags/${version}";
-    hash = "sha256-W89L/3bpvecZdCpLCQOppev+fPc+SXd/T+zZLBH2wJs=";
+    hash = "sha256-f1piE79TLVLtIe9/DaLhXss/ifhU719nEylyl70SVJc=";
   };
 
   build-system = [ setuptools-scm ];
