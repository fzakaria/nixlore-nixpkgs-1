From: "Rohit Singh" <rsrohitsingh682@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-connect: fix build
Date: Sat, 29 Mar 2025 17:42:04 +0000
Message-ID: <394385.patch.784b7902e233@nixpkgs.nixlore.dev>
In-Reply-To: <394385@nixpkgs.nixlore.dev>
References: <394385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394385/commits/784b7902e233bfef717e7e6864bb8f9668817dbf
X-GitHub-Login: sinrohit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test path `tests/tls` is probably removed or does not exits.
---
 pkgs/development/python-modules/clickhouse-connect/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/clickhouse-connect/default.nix b/pkgs/development/python-modules/clickhouse-connect/default.nix
index eb7e7844ce2b..3cddd564499d 100644
--- a/pkgs/development/python-modules/clickhouse-connect/default.nix
+++ b/pkgs/development/python-modules/clickhouse-connect/default.nix
@@ -61,7 +61,6 @@ buildPythonPackage rec {
   # these tests require a running clickhouse instance
   disabledTestPaths = [
     "tests/integration_tests"
-    "tests/tls"
   ];
 
   pythonImportsCheck = [
