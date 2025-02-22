From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-on-whales: mark as broken on pydantic_1
Date: Sat, 22 Feb 2025 23:03:34 +0000
Message-ID: <384360.patch.c65b86ecc2b5@nixpkgs.nixlore.dev>
In-Reply-To: <384360@nixpkgs.nixlore.dev>
References: <384360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384360/commits/c65b86ecc2b5e03a80aafa7cd93c42358156e9ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-on-whales/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/python-on-whales/default.nix b/pkgs/development/python-modules/python-on-whales/default.nix
index bbe238cde817..b87ee061861e 100644
--- a/pkgs/development/python-modules/python-on-whales/default.nix
+++ b/pkgs/development/python-modules/python-on-whales/default.nix
@@ -27,6 +27,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "pydantic"
+  ];
+
   dependencies = [
     pydantic
     requests
@@ -44,5 +48,8 @@ buildPythonPackage rec {
     changelog = "https://github.com/gabrieldemarmiesse/python-on-whales/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
+    # Overriding pydantic to pydantic_1 in this derivation is invalid:
+    # ImportError: cannot import name 'AliasChoices' from 'pydantic'
+    broken = lib.versionOlder pydantic.version "2";
   };
 }
