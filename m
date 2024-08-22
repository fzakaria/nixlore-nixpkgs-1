From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.pgvector: switch to pypa builder
Date: Thu, 22 Aug 2024 03:03:51 +0000
Message-ID: <336456.patch.f3db38a00916@nixpkgs.nixlore.dev>
In-Reply-To: <336456@nixpkgs.nixlore.dev>
References: <336456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336456/commits/f3db38a0091649c30214a480ceafb0e3fda567a4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgvector/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
index ae91221eca80..eb09e3238eab 100644
--- a/pkgs/development/python-modules/pgvector/default.nix
+++ b/pkgs/development/python-modules/pgvector/default.nix
@@ -14,6 +14,7 @@
   pytestCheckHook,
   pythonOlder,
   scipy,
+  setuptools,
   sqlalchemy,
   sqlmodel,
 }:
@@ -21,7 +22,7 @@
 buildPythonPackage rec {
   pname = "pgvector";
   version = "0.3.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -32,7 +33,9 @@ buildPythonPackage rec {
     hash = "sha256-8F2tNUtRgeIK/1utkbL+xF/bTlJxvhn+RxerpGMUP/k=";
   };
 
-  propagatedBuildInputs = [ numpy ];
+  build-system = [ setuptools ];
+
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [
     asyncpg
