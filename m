From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.automx2: 2024.2 -> 2025.1
Date: Thu, 02 Jan 2025 00:16:41 +0000
Message-ID: <370074.patch.8e5e7e2202e4@nixpkgs.nixlore.dev>
In-Reply-To: <370074@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074/commits/8e5e7e2202e4bc992f4d3e02c549a94d2a26b588
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release adds support for `sd_notify()`, which allows the
corresponding `services.automx2` module to deprecate a `sleep`
workaround.

See also: https://github.com/rseichter/automx2/issues/29
---
 pkgs/development/python-modules/automx2/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
index 8b3604c4e2c2..1f08f26f5a81 100644
--- a/pkgs/development/python-modules/automx2/default.nix
+++ b/pkgs/development/python-modules/automx2/default.nix
@@ -7,12 +7,13 @@
   ldap3,
   pytestCheckHook,
   pythonOlder,
+  pythonPackages,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "automx2";
-  version = "2024.2";
+  version = "2025.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "rseichter";
     repo = "automx2";
     tag = version;
-    hash = "sha256-7SbSKSjDHTppdqfPPKvuWbdoksHa6BMIOXOq0jDggTE=";
+    hash = "sha256-EG0S8Ie9U1nV96th7NdGsbAWXLVoqddHbGdHt/FUlqE=";
   };
 
   nativeBuildInputs = [ setuptools ];
