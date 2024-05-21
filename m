From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.aioimaplib: refactor
Date: Tue, 21 May 2024 18:46:27 +0000
Message-ID: <313457.patch.493cf1b1f825@nixpkgs.nixlore.dev>
In-Reply-To: <313457@nixpkgs.nixlore.dev>
References: <313457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313457/commits/493cf1b1f82517832d9dbf9aa1450aee32ec74fd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove nose
- update disabled
- update build-system
---
 .../python-modules/aioimaplib/default.nix     | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
index 84020ba7ac54..e5c1a9822f5f 100644
--- a/pkgs/development/python-modules/aioimaplib/default.nix
+++ b/pkgs/development/python-modules/aioimaplib/default.nix
@@ -1,48 +1,51 @@
 { lib
-, pythonOlder
-, pythonAtLeast
 , asynctest
 , buildPythonPackage
 , docutils
 , fetchFromGitHub
 , imaplib2
 , mock
-, nose
 , pyopenssl
 , pytestCheckHook
+, pythonAtLeast
+, pythonOlder
 , pytz
+, setuptools
 , tzlocal
 }:
 
 buildPythonPackage rec {
   pname = "aioimaplib";
   version = "1.0.1";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "bamthomas";
-    repo = pname;
-    rev = version;
+    repo = "aioimaplib";
+    rev = "refs/tags/${version}";
     hash = "sha256-7Ta0BhtQSm228vvUa5z+pzM3UC7+BskgBNjxsbEb9P0=";
   };
 
-  # https://github.com/bamthomas/aioimaplib/issues/54
-  doCheck = pythonOlder "3.11";
+  build-system = [
+    setuptools
+  ];
 
   nativeCheckInputs = [
     asynctest
     docutils
     imaplib2
     mock
-    nose
     pyopenssl
     pytestCheckHook
     pytz
     tzlocal
   ];
 
+  # https://github.com/bamthomas/aioimaplib/issues/54
+  doCheck = pythonOlder "3.11";
+
   disabledTests = [
     # https://github.com/bamthomas/aioimaplib/issues/77
     "test_get_quotaroot"
