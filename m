From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rq: backport patch for redis6 compat
Date: Mon, 26 May 2025 12:38:59 +0000
Message-ID: <411099.patch.5946e663800d@nixpkgs.nixlore.dev>
In-Reply-To: <411099@nixpkgs.nixlore.dev>
References: <411099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411099/commits/5946e663800d6e711038d67d6d143667efd6a43a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/rq/default.nix | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index e763c70e25ba..bcb757a0411b 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildPythonPackage,
+  fetchpatch,
 
   # build-system
   hatchling,
@@ -31,6 +32,13 @@ buildPythonPackage rec {
     hash = "sha256-NUs544J/pC2QNyR2aIlac2P06so7JmB2P6FB/gmR7wI=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/rq/rq/commit/18c0f30c6aa0de2c55fba64105b1cb0495d728cf.patch";
+      hash = "sha256-woWW8SkKXrMyDW+tY+ItxO/tuHHuuZhW+OJxwTTZucI=";
+    })
+  ];
+
   build-system = [ hatchling ];
 
   dependencies = [
@@ -49,16 +57,11 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  disabledTests =
-    [
-      # https://github.com/rq/rq/issues/2248
-      "test_work_and_quit"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # PermissionError: [Errno 13] Permission denied: '/tmp/rq-tests.txt'
-      "test_deleted_jobs_arent_executed"
-      "test_suspend_worker_execution"
-    ];
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # PermissionError: [Errno 13] Permission denied: '/tmp/rq-tests.txt'
+    "test_deleted_jobs_arent_executed"
+    "test_suspend_worker_execution"
+  ];
 
   pythonImportsCheck = [ "rq" ];
 
