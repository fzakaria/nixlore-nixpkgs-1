From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.commoncode: 31.2.1 -> 32.0.0
Date: Thu, 05 Sep 2024 20:36:14 +0000
Message-ID: <339904.patch.c427110f0a4c@nixpkgs.nixlore.dev>
In-Reply-To: <339904@nixpkgs.nixlore.dev>
References: <339904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339904/commits/c427110f0a4cbe953887a6ba534dd8b341365c86
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nexB/commoncode/compare/refs/tags/v31.2.1...v32.0.0

Changelog: https://github.com/nexB/commoncode/blob/v32.0.0/CHANGELOG.rst
---
 .../python-modules/commoncode/default.nix         | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/commoncode/default.nix b/pkgs/development/python-modules/commoncode/default.nix
index 7cc96f4d856f..359f1935f2fc 100644
--- a/pkgs/development/python-modules/commoncode/default.nix
+++ b/pkgs/development/python-modules/commoncode/default.nix
@@ -6,7 +6,6 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
-  fetchpatch2,
   pytest-xdist,
   pytestCheckHook,
   pythonOlder,
@@ -18,26 +17,18 @@
 
 buildPythonPackage rec {
   pname = "commoncode";
-  version = "31.2.1";
+  version = "32.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "nexB";
     repo = "commoncode";
     rev = "refs/tags/v${version}";
-    hash = "sha256-4ZgyNlMj1i1fRru4wgDOyP3qzbne8D2eH/tFI60kgrE=";
+    hash = "sha256-yqvsBJHrxVkSqp3QnYmHDJr3sef/g4pkSlkSioYuOc4=";
   };
 
-  patches = [
-    # https://github.com/nexB/commoncode/pull/66
-    (fetchpatch2 {
-      url = "https://github.com/nexB/commoncode/commit/4f87b3c9272dcf209b9c4b997e98b58e0edaf570.patch";
-      hash = "sha256-loUtAww+SK7kMt5uqZmLQ8Wg/OqB7LWVA4BiztnwHsA=";
-    })
-  ];
-
   dontConfigure = true;
 
   build-system = [ setuptools-scm ];
