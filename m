From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python313Packages.passlib: turn into wrapper around libpass
Date: Thu, 03 Apr 2025 21:34:41 +0000
Message-ID: <395862.patch.917afc5683bc@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/917afc5683bc86e7a6e63c3adda2cef68904b307
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/passlib/default.nix        | 58 +++----------------
 1 file changed, 7 insertions(+), 51 deletions(-)

diff --git a/pkgs/development/python-modules/passlib/default.nix b/pkgs/development/python-modules/passlib/default.nix
index a82f16db5f26..a835196935f8 100644
--- a/pkgs/development/python-modules/passlib/default.nix
+++ b/pkgs/development/python-modules/passlib/default.nix
@@ -1,58 +1,14 @@
 {
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  argon2-cffi,
-  bcrypt,
-  cryptography,
-  hatchling,
-  pytestCheckHook,
-  pytest-archon,
-  pytest-xdist,
-  typing-extensions,
+  libpass,
+  mkPythonMetaPackage,
 }:
 
-buildPythonPackage rec {
+mkPythonMetaPackage {
   pname = "passlib";
-  version = "1.9.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ThirVondukr";
-    repo = "passlib";
-    tag = version;
-    hash = "sha256-Q5OEQkty0/DugRvF5LA+PaDDlF/6ysx4Nel5K2kH5s4=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [ typing-extensions ];
-
-  optional-dependencies = {
-    argon2 = [ argon2-cffi ];
-    bcrypt = [ bcrypt ];
-    totp = [ cryptography ];
-  };
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-archon
-    pytest-xdist
-  ] ++ lib.flatten (lib.attrValues optional-dependencies);
-
-  pythonImportsCheck = [ "passlib" ];
-
-  disabledTests = [
-    # timming sensitive
-    "test_dummy_verify"
-    "test_encrypt_cost_timing"
-  ];
-
+  inherit (libpass) version;
+  dependencies = [ libpass ];
+  optional-dependencies = libpass.optional-dependencies or { };
   meta = {
-    changelog = "https://github.com/ThirVondukr/passlib/blob/${src.tag}/CHANGELOG.md";
-    description = "Password hashing library for Python";
-    homepage = "https://github.com/ThirVondukr/passlib";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ dotlambda ];
+    inherit (libpass.meta) changelog description homepage;
   };
 }
