From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.agate: 1.9.1 -> 1.11.0
Date: Tue, 23 Jul 2024 14:17:50 +0000
Message-ID: <329420.patch.1440362eb946@nixpkgs.nixlore.dev>
In-Reply-To: <329420@nixpkgs.nixlore.dev>
References: <329420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329420/commits/1440362eb9462ebdcbdb158b0eb90dde93db1870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wireservice/agate/compare/refs/tags/1.9.1...1.11.0

Changelog: https://github.com/wireservice/agate/blob/1.11.0/CHANGELOG.rst
---
 pkgs/development/python-modules/agate/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/agate/default.nix b/pkgs/development/python-modules/agate/default.nix
index 4581a22cbf4f..f5a0e1f19be9 100644
--- a/pkgs/development/python-modules/agate/default.nix
+++ b/pkgs/development/python-modules/agate/default.nix
@@ -14,22 +14,21 @@
   python-slugify,
   pythonOlder,
   pytimeparse,
-  pytz,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "agate";
-  version = "1.9.1";
+  version = "1.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "wireservice";
     repo = "agate";
     rev = "refs/tags/${version}";
-    hash = "sha256-I7jvZA/m06kUuUcfglySaroDbJ5wbgiF2lb84EFPmpw=";
+    hash = "sha256-JVBf21as4DNmGT84dSG+54RIU6PbRBoLPSsWj2FGXxc=";
   };
 
   build-system = [ setuptools ];
@@ -49,7 +48,6 @@ buildPythonPackage rec {
     lxml
     pyicu
     pytestCheckHook
-    pytz
   ];
 
   pythonImportsCheck = [ "agate" ];
