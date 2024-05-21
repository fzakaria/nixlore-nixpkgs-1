From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.lnkparse3: 1.4.0 -> 1.5.0
Date: Tue, 21 May 2024 12:36:53 +0000
Message-ID: <313387.patch.ccf57ee1ec61@nixpkgs.nixlore.dev>
In-Reply-To: <313387@nixpkgs.nixlore.dev>
References: <313387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313387/commits/ccf57ee1ec618e8ff15b53d15acce59167dcded9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Matmaus/LnkParse3/compare/refs/tags/v1.4.0...v1.5.0

Changelog: https://github.com/Matmaus/LnkParse3/blob/1.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/lnkparse3/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lnkparse3/default.nix b/pkgs/development/python-modules/lnkparse3/default.nix
index 94fd7aaee190..ffeb5c7cb86c 100644
--- a/pkgs/development/python-modules/lnkparse3/default.nix
+++ b/pkgs/development/python-modules/lnkparse3/default.nix
@@ -3,12 +3,13 @@
 , fetchFromGitHub
 , pytestCheckHook
 , pythonOlder
+, pyyaml
 , setuptools
 }:
 
 buildPythonPackage rec {
   pname = "lnkparse3";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -17,13 +18,17 @@ buildPythonPackage rec {
     owner = "Matmaus";
     repo = "LnkParse3";
     rev = "refs/tags/v${version}";
-    hash = "sha256-aWMkLFbmikdj4mlAPpo0qrxfE8zgRcSV83aiws03XsQ=";
+    hash = "sha256-oyULNRjC0pcVUOeTjjW3g3mB7KySYcwAS+/KwQEIkK4=";
   };
 
   nativeBuildInputs = [
     setuptools
   ];
 
+  propagatedBuildInputs = [
+    pyyaml
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
