From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyheos: fix tests on Darwin
Date: Wed, 09 Apr 2025 23:42:32 +0000
Message-ID: <397525.patch.26c3976a6218@nixpkgs.nixlore.dev>
In-Reply-To: <397525@nixpkgs.nixlore.dev>
References: <397525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397525/commits/26c3976a62184477e18bc47263e497730739fd87
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyheos/default.nix            | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyheos/default.nix b/pkgs/development/python-modules/pyheos/default.nix
index 269a963f6f3b..ad154e5cd6ea 100644
--- a/pkgs/development/python-modules/pyheos/default.nix
+++ b/pkgs/development/python-modules/pyheos/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   pytest-asyncio,
   pytestCheckHook,
+  stdenv,
   syrupy,
 }:
 
@@ -28,10 +29,17 @@ buildPythonPackage rec {
     syrupy
   ];
 
-  disabledTests = [
-    # accesses network
-    "test_connect_timeout"
-  ];
+  disabledTests =
+    [
+      # accesses network
+      "test_connect_timeout"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # OSError: could not bind on any address out of [('127.0.0.2', 1255)]
+      "test_failover"
+    ];
+
+  __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "pyheos" ];
 
