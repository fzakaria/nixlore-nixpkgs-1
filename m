From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ms-active-directory: 1.14.0 -> 1.14.1
Date: Thu, 12 Sep 2024 07:07:33 +0000
Message-ID: <341323.patch.e3425c65d6f0@nixpkgs.nixlore.dev>
In-Reply-To: <341323@nixpkgs.nixlore.dev>
References: <341323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341323/commits/e3425c65d6f0f42624c6aec0481df2cb29f711d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zorn96/ms_active_directory/compare/refs/tags/v1.14.0...v1.14.1

Changelog: https://github.com/zorn96/ms_active_directory/releases/tag/v1.14.1
---
 .../python-modules/ms-active-directory/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/ms-active-directory/default.nix b/pkgs/development/python-modules/ms-active-directory/default.nix
index 074b4bf380eb..7844373918f5 100644
--- a/pkgs/development/python-modules/ms-active-directory/default.nix
+++ b/pkgs/development/python-modules/ms-active-directory/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   dnspython,
   fetchFromGitHub,
-  fetchpatch,
   ldap3,
   pyasn1,
   pycryptodome,
@@ -15,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "ms-active-directory";
-  version = "1.14.0";
+  version = "1.14.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -24,18 +23,9 @@ buildPythonPackage rec {
     owner = "zorn96";
     repo = "ms_active_directory";
     rev = "refs/tags/v${version}";
-    hash = "sha256-E0GzKkpQU9pJ1a1N0NZjB2Q99yMlJkzNR0QzyiUzOpg=";
+    hash = "sha256-ZFIeG95+G9ofk54bYZpqu8uVfzjqsOrwWlIZvQgIWRI=";
   };
 
-  patches = [
-    # Fix introduced syntax errors, https://github.com/zorn96/ms_active_directory/pull/88
-    (fetchpatch {
-      name = "fix-syntax.patch";
-      url = "https://github.com/zorn96/ms_active_directory/pull/88/commits/35da06a224b9bff6d36ddbd2dee8fdedab7e17bc.patch";
-      hash = "sha256-0WGyr3Q4vcfFU72fox3/3AdHCmjzf6jGCGPx5vhhUvM=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
