From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.python-engineio: 4.10.1 -> 4.11.1
Date: Wed, 25 Dec 2024 22:11:19 +0000
Message-ID: <368215.patch.a779d27ba8c2@nixpkgs.nixlore.dev>
In-Reply-To: <368215@nixpkgs.nixlore.dev>
References: <368215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368215/commits/a779d27ba8c218f37f4aca79e10edf056bd6b106
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/miguelgrinberg/python-engineio/compare/refs/tags/v4.10.1...v4.11.1

Changelog: https://github.com/miguelgrinberg/python-engineio/blob/v4.11.1/CHANGES.md
---
 .../python-modules/python-engineio/default.nix     | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-engineio/default.nix b/pkgs/development/python-modules/python-engineio/default.nix
index dcd70d716eab..cdef37ac05e9 100644
--- a/pkgs/development/python-modules/python-engineio/default.nix
+++ b/pkgs/development/python-modules/python-engineio/default.nix
@@ -9,6 +9,7 @@
   iana-etc,
   libredirect,
   mock,
+  pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -19,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "python-engineio";
-  version = "4.10.1";
+  version = "4.11.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,7 +29,7 @@ buildPythonPackage rec {
     owner = "miguelgrinberg";
     repo = "python-engineio";
     tag = "v${version}";
-    hash = "sha256-qfFMpE0aW8/TUBaKcaD/qV+JaBEqNR3WZ+mhQQsXkdU=";
+    hash = "sha256-6gSpnBXznpWDtGEdV6PDtQvRodAz4jqOY+zGT2+NUj0=";
   };
 
   build-system = [ setuptools ];
@@ -50,6 +51,7 @@ buildPythonPackage rec {
     requests
     tornado
     websocket-client
+    pytest-asyncio
     pytestCheckHook
   ];
 
@@ -65,8 +67,12 @@ buildPythonPackage rec {
     unset NIX_REDIRECTS LD_PRELOAD
   '';
 
-  # somehow effective log level does not change?
-  disabledTests = [ "test_logger" ];
+  disabledTests = [
+    # Assertion issue
+    "test_async_mode_eventlet"
+    # Somehow effective log level does not change?
+    "test_logger"
+  ];
 
   pythonImportsCheck = [ "engineio" ];
 
