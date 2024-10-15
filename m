From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.qcodes: 0.48.0 -> 0.49.0
Date: Tue, 15 Oct 2024 13:16:10 +0000
Message-ID: <348789.patch.eee9e1f686b2@nixpkgs.nixlore.dev>
In-Reply-To: <348789@nixpkgs.nixlore.dev>
References: <348789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348789/commits/eee9e1f686b21e6c053b94bc8c0bab53e3826cd4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/Qcodes/compare/refs/tags/v0.48.0...v0.49.0

Changelog: https://github.com/QCoDeS/Qcodes/releases/tag/v0.49.0
---
 pkgs/development/python-modules/qcodes/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
index e10eb77d2816..01ae8380228c 100644
--- a/pkgs/development/python-modules/qcodes/default.nix
+++ b/pkgs/development/python-modules/qcodes/default.nix
@@ -6,7 +6,6 @@
   # build-system
   setuptools,
   versioningit,
-  wheel,
 
   # dependencies
   broadbean,
@@ -45,8 +44,6 @@
   sphinx,
   sphinx-issues,
   towncrier,
-  opencensus,
-  opencensus-ext-azure,
 
   # checks
   deepdiff,
@@ -62,20 +59,19 @@
 
 buildPythonPackage rec {
   pname = "qcodes";
-  version = "0.48.0";
+  version = "0.49.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "Qcodes";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Q1WyuK1mCbs75kGY1Aaw7S5EfFRjwqzZnhNyeSx7qc8=";
+    hash = "sha256-AlrQH0yKbEz+ICdvWWjMD7LQvWl36cFWlp+fegAmtL8=";
   };
 
   build-system = [
     setuptools
     versioningit
-    wheel
   ];
 
   dependencies = [
@@ -125,10 +121,6 @@ buildPythonPackage rec {
     loop = [
       # qcodes-loop
     ];
-    opencensus = [
-      opencensus
-      opencensus-ext-azure
-    ];
     refactor = [
       libcst
     ];
