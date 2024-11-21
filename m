From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python312Packages.walrus: use redisTestHook
Date: Thu, 21 Nov 2024 12:04:40 +0000
Message-ID: <357879.patch.44ba8fd41d59@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/44ba8fd41d5915ad26f0dba873a31ff22afc654a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/walrus/default.nix            | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
index 92b58509c7d6..3a4c5691f53f 100644
--- a/pkgs/development/python-modules/walrus/default.nix
+++ b/pkgs/development/python-modules/walrus/default.nix
@@ -2,9 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pkgs,
   pythonOlder,
   redis,
+  redisTestHook,
   setuptools,
   unittestCheckHook,
 }:
@@ -27,16 +27,10 @@ buildPythonPackage rec {
 
   dependencies = [ redis ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  preCheck = ''
-    ${pkgs.redis}/bin/redis-server &
-    REDIS_PID=$!
-  '';
-
-  postCheck = ''
-    kill $REDIS_PID
-  '';
+  nativeCheckInputs = [
+    unittestCheckHook
+    redisTestHook
+  ];
 
   pythonImportsCheck = [ "walrus" ];
 
