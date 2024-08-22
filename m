From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.pgvector: 0.2.4 -> 0.3.2
Date: Thu, 22 Aug 2024 03:03:50 +0000
Message-ID: <336456.patch.cd03867cd0f3@nixpkgs.nixlore.dev>
In-Reply-To: <336456@nixpkgs.nixlore.dev>
References: <336456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336456/commits/cd03867cd0f339ccbbbf498961555dec59043ba2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pgvector/pgvector-python/compare/refs/tags/v0.2.4...v0.3.2

Changelog: https://github.com/pgvector/pgvector-python/blob/refs/tags/v0.3.2/CHANGELOG.md
---
 pkgs/development/python-modules/pgvector/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
index 208165e65fbc..ae91221eca80 100644
--- a/pkgs/development/python-modules/pgvector/default.nix
+++ b/pkgs/development/python-modules/pgvector/default.nix
@@ -13,13 +13,14 @@
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
+  scipy,
   sqlalchemy,
   sqlmodel,
 }:
 
 buildPythonPackage rec {
   pname = "pgvector";
-  version = "0.2.4";
+  version = "0.3.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -28,7 +29,7 @@ buildPythonPackage rec {
     owner = "pgvector";
     repo = "pgvector-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-XKoaEwLW59pV4Dwis7p2L65XoO2zUEa1kXxz6Lgs2d8=";
+    hash = "sha256-8F2tNUtRgeIK/1utkbL+xF/bTlJxvhn+RxerpGMUP/k=";
   };
 
   propagatedBuildInputs = [ numpy ];
@@ -43,6 +44,7 @@ buildPythonPackage rec {
     psycopg2
     pytest-asyncio
     pytestCheckHook
+    scipy
     sqlalchemy
     sqlmodel
   ];
