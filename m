From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.praw: 7.7.1 -> 7.8.0
Date: Mon, 21 Oct 2024 07:20:43 +0000
Message-ID: <350166.patch.439625a0f6c6@nixpkgs.nixlore.dev>
In-Reply-To: <350166@nixpkgs.nixlore.dev>
References: <350166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350166/commits/439625a0f6c69c84c74dd1e32512e6e11cfb0872
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praw-dev/praw/compare/refs/tags/v7.8.0...v7.8.0

Changelog: https://github.com/praw-dev/praw/blob/v7.8.0/CHANGES.rst
---
 .../development/python-modules/praw/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/praw/default.nix b/pkgs/development/python-modules/praw/default.nix
index 08fb2795bd17..c2e34a316578 100644
--- a/pkgs/development/python-modules/praw/default.nix
+++ b/pkgs/development/python-modules/praw/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
-  betamax,
   betamax-matchers,
   betamax-serializers,
+  betamax,
   buildPythonPackage,
   fetchFromGitHub,
+  flit-core,
   mock,
   prawcore,
   pytestCheckHook,
@@ -16,19 +17,21 @@
 
 buildPythonPackage rec {
   pname = "praw";
-  version = "7.7.1";
-  format = "setuptools";
+  version = "7.8.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "praw-dev";
-    repo = pname;
+    repo = "praw";
     rev = "refs/tags/v${version}";
-    hash = "sha256-L7wTHD/ypXVc8GMfl9u16VNb9caLJoXpaMEIzaVVUgo=";
+    hash = "sha256-oJkpFGJswG//5dnfdwkUdAkn8FOuqT/tDoTT5UncOGA=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ flit-core ];
+
+  dependencies = [
     mock
     prawcore
     update-checker
