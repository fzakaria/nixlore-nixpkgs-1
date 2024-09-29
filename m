From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.asyncpg: 0.29.0 -> 0.30.0
Date: Sun, 29 Sep 2024 10:12:02 +0000
Message-ID: <345260.patch.5b35070c8bf5@nixpkgs.nixlore.dev>
In-Reply-To: <345260@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260/commits/5b35070c8bf58afcbd8fdd65b65c06b43f778093
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release supports PostgreSQL 17.

https://github.com/MagicStack/asyncpg/releases/tag/v0.30.0
---
 pkgs/development/python-modules/asyncpg/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
index b855d952ed2d..bc993bda0d59 100644
--- a/pkgs/development/python-modules/asyncpg/default.nix
+++ b/pkgs/development/python-modules/asyncpg/default.nix
@@ -8,18 +8,19 @@
   pythonOlder,
   pytest-xdist,
   pytestCheckHook,
+  distro,
 }:
 
 buildPythonPackage rec {
   pname = "asyncpg";
-  version = "0.29.0";
+  version = "0.30.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0cSeH0T/+v2aVeGpsQFZCFnYgdY56ikiUW9dnFEtNU4=";
+    hash = "sha256-xVHpkoq2cHYC9EgRgX+CujxEbgGL/h06vsyLpfPqyFE=";
   };
 
   # sandboxing issues on aarch64-darwin, see https://github.com/NixOS/nixpkgs/issues/198495
@@ -34,6 +35,7 @@ buildPythonPackage rec {
     postgresql
     pytest-xdist
     pytestCheckHook
+    distro
   ];
 
   preCheck = ''
