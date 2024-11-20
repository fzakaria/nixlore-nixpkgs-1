From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.mailsuite: 1.9.16 -> 1.9.18
Date: Wed, 20 Nov 2024 19:51:06 +0000
Message-ID: <357642.patch.c532371d8423@nixpkgs.nixlore.dev>
In-Reply-To: <357642@nixpkgs.nixlore.dev>
References: <357642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357642/commits/c532371d8423fb13baaa7c5a41790b7be0a0de17
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mailsuite/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
index f6cb1a2a2330..a58dfba8dbea 100644
--- a/pkgs/development/python-modules/mailsuite/default.nix
+++ b/pkgs/development/python-modules/mailsuite/default.nix
@@ -16,18 +16,22 @@
 
 buildPythonPackage rec {
   pname = "mailsuite";
-  version = "1.9.16";
+  version = "1.9.18";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rfavOOivttXXmdA/Nl3jUmXIUQrjxDDZ8cHcNIJQL6U=";
+    hash = "sha256-3rK5PgcAOKVvZbFT7PaZX9lhU8yKpPQozvh2F8mTkfA=";
   };
 
   nativeBuildInputs = [ hatchling ];
 
+  pythonRelaxDeps = [
+    "mail-parser"
+  ];
+
   propagatedBuildInputs = [
     dnspython
     expiringdict
