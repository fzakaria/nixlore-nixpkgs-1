From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] python312Packages.firebase-messaging: 0.3.0 -> 0.4.4
Date: Thu, 03 Oct 2024 02:49:22 +0000
Message-ID: <346048.patch.7903bc9ffab4@nixpkgs.nixlore.dev>
In-Reply-To: <346048@nixpkgs.nixlore.dev>
References: <346048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346048/commits/7903bc9ffab486acc42b4a2114bae9b82242c8fd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sdb9696/firebase-messaging/compare/refs/tags/0.3.0...0.4.4

Changelog: https://github.com/sdb9696/firebase-messaging/releases/tag/0.4.4
---
 .../firebase-messaging/default.nix            | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/firebase-messaging/default.nix b/pkgs/development/python-modules/firebase-messaging/default.nix
index 15c39a634980..a64bc19ea2e6 100644
--- a/pkgs/development/python-modules/firebase-messaging/default.nix
+++ b/pkgs/development/python-modules/firebase-messaging/default.nix
@@ -6,8 +6,9 @@
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
+  hatchling,
   http-ece,
-  poetry-core,
+  myst-parser,
   protobuf,
   pytest-asyncio,
   pytest-mock,
@@ -23,16 +24,16 @@
 
 buildPythonPackage rec {
   pname = "firebase-messaging";
-  version = "0.3.0";
+  version = "0.4.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "sdb9696";
     repo = "firebase-messaging";
     rev = "refs/tags/${version}";
-    hash = "sha256-pZpnekJ11yx3L8l56vZOa4uS+jJMxUkYODgNAqysVeY=";
+    hash = "sha256-duUqDioIBo2QQP/4VGGwklDt4F8pDm/sHrvOx4wcTWQ=";
   };
 
   outputs = [
@@ -40,12 +41,19 @@ buildPythonPackage rec {
     "doc"
   ];
 
+  build-system = [
+    hatchling
+  ];
+
   nativeBuildInputs = [
-    poetry-core
     sphinxHook
   ] ++ optional-dependencies.docs;
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [
+    "http-ece"
+  ];
+
+  dependencies = [
     aiohttp
     cryptography
     http-ece
@@ -54,6 +62,7 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     docs = [
+      myst-parser
       sphinx
       sphinx-autodoc-typehints
       sphinx-rtd-theme
