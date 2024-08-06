From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyatv: modernize
Date: Tue, 06 Aug 2024 12:37:55 +0000
Message-ID: <332717.patch.6d46564f410e@nixpkgs.nixlore.dev>
In-Reply-To: <332717@nixpkgs.nixlore.dev>
References: <332717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332717/commits/6d46564f410ea325eea28972832193abf1e953da
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyatv/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyatv/default.nix b/pkgs/development/python-modules/pyatv/default.nix
index 10667bc2f4f2..846c1d71a76a 100644
--- a/pkgs/development/python-modules/pyatv/default.nix
+++ b/pkgs/development/python-modules/pyatv/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "pytest-runner" ""
+      --replace-fail "pytest-runner" ""
   '';
 
   pythonRelaxDeps = [
@@ -62,11 +62,9 @@ buildPythonPackage rec {
     "zeroconf"
   ];
 
-  nativeBuildInputs = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     async-timeout
     chacha20poly1305-reuseable
@@ -93,11 +91,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests =
-    [
-      # https://github.com/postlund/pyatv/issues/2307
-      "test_zeroconf_service_published"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.12") [
+    lib.optionals (pythonAtLeast "3.12") [
       # https://github.com/postlund/pyatv/issues/2365
       "test_simple_dispatch"
     ]
