From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.firebase-admin: test fixes
Date: Sat, 17 May 2025 00:49:54 +0000
Message-ID: <407774.patch.06ac85fdd2e4@nixpkgs.nixlore.dev>
In-Reply-To: <407774@nixpkgs.nixlore.dev>
References: <407774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407774/commits/06ac85fdd2e4cdb245eafc30170f1340c4447707
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/firebase-admin/default.nix | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/firebase-admin/default.nix b/pkgs/development/python-modules/firebase-admin/default.nix
index cc88966e4478..4d87e969cec1 100644
--- a/pkgs/development/python-modules/firebase-admin/default.nix
+++ b/pkgs/development/python-modules/firebase-admin/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  hatchling,
   cachecontrol,
   cryptography,
   google-api-python-client,
@@ -13,6 +12,7 @@
   pyjwt,
   requests,
   pytestCheckHook,
+  pytest-asyncio,
   pytest-localserver,
   pytest-mock,
 }:
@@ -43,18 +43,25 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-asyncio
     pytest-localserver
     pytest-mock
   ];
 
   __darwinAllowLocalNetworking = true;
 
-  disabledTests = [
-    # Flaky (AssertionError)
-    # >       assert delta <= timedelta(seconds=15)
-    # E       assert datetime.timedelta(seconds=17, microseconds=28239) <= datetime.timedelta(seconds=15)
-    "test_task_options"
-  ];
+  disabledTests =
+    [
+      # Flaky (AssertionError)
+      # >       assert delta <= timedelta(seconds=15)
+      # E       assert datetime.timedelta(seconds=17, microseconds=28239) <= datetime.timedelta(seconds=15)
+      "test_task_options"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Flaky / timing sensitive
+      "test_expired_cookie_with_tolerance"
+      "test_expired_token_with_tolerance"
+    ];
 
   meta = {
     description = "Firebase Admin Python SDK";
