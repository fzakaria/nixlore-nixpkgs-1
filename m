From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pycontrol4: 1.1.2 -> 1.2.0
Date: Wed, 28 Aug 2024 16:00:10 +0000
Message-ID: <337965.patch.c8c4f3855c99@nixpkgs.nixlore.dev>
In-Reply-To: <337965@nixpkgs.nixlore.dev>
References: <337965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337965/commits/c8c4f3855c993b6d9f1cee09f5d7d11b51239c8a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lawtancool/pyControl4/compare/refs/tags/v1.1.2...v1.2.0

Changelog: https://github.com/lawtancool/pyControl4/releases/tag/v1.2.0
---
 .../python-modules/pycontrol4/default.nix      | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pycontrol4/default.nix b/pkgs/development/python-modules/pycontrol4/default.nix
index e2ced48ec29a..7363381bdecd 100644
--- a/pkgs/development/python-modules/pycontrol4/default.nix
+++ b/pkgs/development/python-modules/pycontrol4/default.nix
@@ -6,13 +6,13 @@
   setuptools,
   aiohttp,
   xmltodict,
-  python-socketio,
+  python-socketio-v4,
   websocket-client,
 }:
 
 buildPythonPackage rec {
   pname = "pycontrol4";
-  version = "1.1.2";
+  version = "1.2.0";
 
   disabled = pythonOlder "3.6";
 
@@ -22,20 +22,15 @@ buildPythonPackage rec {
     owner = "lawtancool";
     repo = "pyControl4";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oKKc9s3/fO7cFMjOeKtpvEwmfglxI2lxlN3EIva7zR8=";
+    hash = "sha256-1gZebYseuEBI0dlXlD72f/uozNuoxHPqVsc8AWJV148=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "python-socketio>=4,<5" "python-socketio>=4"
-  '';
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     xmltodict
-    python-socketio
+    python-socketio-v4
     websocket-client
   ];
 
@@ -50,6 +45,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    changelog = "https://github.com/lawtancool/pyControl4/releases/tag/v${version}";
     description = "Python 3 asyncio package for interacting with Control4 systems";
     homepage = "https://github.com/lawtancool/pyControl4";
     license = licenses.asl20;
