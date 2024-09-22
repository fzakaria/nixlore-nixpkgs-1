From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.hyrule: 0.6.0 -> 0.7.0
Date: Sun, 22 Sep 2024 15:24:29 +0000
Message-ID: <343747.patch.ea97c3fed13d@nixpkgs.nixlore.dev>
In-Reply-To: <343747@nixpkgs.nixlore.dev>
References: <343747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343747/commits/ea97c3fed13d851af8e4836f78ee8f6c1efc9476
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hylang/hylure/releases/tag/0.7.0
---
 pkgs/development/python-modules/hyrule/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/hyrule/default.nix b/pkgs/development/python-modules/hyrule/default.nix
index 3229e5137ea1..d62e3ab517a1 100644
--- a/pkgs/development/python-modules/hyrule/default.nix
+++ b/pkgs/development/python-modules/hyrule/default.nix
@@ -4,27 +4,24 @@
   fetchFromGitHub,
   hy,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "hyrule";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "hylang";
     repo = "hyrule";
     rev = "refs/tags/${version}";
-    hash = "sha256-pmJhhOpNxVEUH8YwBUKSywYgYu43oLSmpWJM4HXGMiI=";
+    hash = "sha256-w1Q2w/P1bDt/F1+zTkUFi5PxycXXE3p0qadfBcyWElg=";
   };
 
   build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ hy ];
+  dependencies = [ hy ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
