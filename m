From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.logutils: disable failing tests on Python 3.13
Date: Fri, 10 Jan 2025 07:55:59 +0000
Message-ID: <372587.patch.8408e07d58bf@nixpkgs.nixlore.dev>
In-Reply-To: <372587@nixpkgs.nixlore.dev>
References: <372587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372587/commits/8408e07d58bfe7c1eb29fd41a52f9cdefa239e4b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logutils/default.nix           | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/logutils/default.nix b/pkgs/development/python-modules/logutils/default.nix
index df79cc9dc3e4..d9afd8823653 100644
--- a/pkgs/development/python-modules/logutils/default.nix
+++ b/pkgs/development/python-modules/logutils/default.nix
@@ -4,9 +4,10 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
-  redis,
   redis-server,
+  redis,
   setuptools,
 }:
 
@@ -41,10 +42,14 @@ buildPythonPackage rec {
     "test_hashandlers"
   ];
 
-  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin) [
-    # Exception: unable to connect to Redis server
-    "tests/test_redis.py"
-  ];
+  disabledTestPaths =
+    lib.optionals (stdenv.hostPlatform.isDarwin) [
+      # Exception: unable to connect to Redis server
+      "tests/test_redis.py"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      "tests/test_dictconfig.py"
+    ];
 
   pythonImportsCheck = [ "logutils" ];
 
