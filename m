From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python312Packages.rq: use redisTestHook
Date: Thu, 21 Nov 2024 12:04:32 +0000
Message-ID: <357879.patch.3eae37bb919e@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/3eae37bb919e5ab2079d600c52f2f05bc01b9491
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rq/default.nix | 12 ++----------
 pkgs/top-level/python-packages.nix             |  4 +---
 2 files changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index 45a173bfad46..4cf4b2ef1ec2 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -14,7 +14,7 @@
   # tests
   psutil,
   pytestCheckHook,
-  redis-server,
+  redisTestHook,
   sentry-sdk,
 }:
 
@@ -42,18 +42,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     psutil
     pytestCheckHook
+    redisTestHook
     sentry-sdk
   ];
 
-  preCheck = ''
-    PATH=$out/bin:$PATH
-    ${redis-server}/bin/redis-server &
-  '';
-
-  postCheck = ''
-    kill %%
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   disabledTests = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02e4f1817006..1d045dac0f07 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14655,9 +14655,7 @@ self: super: with self; {
 
   rpyc = callPackage ../development/python-modules/rpyc { };
 
-  rq = callPackage ../development/python-modules/rq {
-    redis-server = pkgs.redis;
-  };
+  rq = callPackage ../development/python-modules/rq { };
 
   rsa = callPackage ../development/python-modules/rsa { };
 
