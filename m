From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firebase-admin: disable flaky tests for all platforms
Date: Wed, 04 Jun 2025 16:12:57 +0000
Message-ID: <413962.patch.a4778902695d@nixpkgs.nixlore.dev>
In-Reply-To: <413962@nixpkgs.nixlore.dev>
References: <413962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413962/commits/a4778902695dc35a66b173b73608b55d7b4044b0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests that were marked as flaky on darwin fail on other platforms in Hydra. Disabled for all.
---
 .../python-modules/firebase-admin/default.nix | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/firebase-admin/default.nix b/pkgs/development/python-modules/firebase-admin/default.nix
index 4d87e969cec1..d2d91cfe4bfe 100644
--- a/pkgs/development/python-modules/firebase-admin/default.nix
+++ b/pkgs/development/python-modules/firebase-admin/default.nix
@@ -50,18 +50,16 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  disabledTests =
-    [
-      # Flaky (AssertionError)
-      # >       assert delta <= timedelta(seconds=15)
-      # E       assert datetime.timedelta(seconds=17, microseconds=28239) <= datetime.timedelta(seconds=15)
-      "test_task_options"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Flaky / timing sensitive
-      "test_expired_cookie_with_tolerance"
-      "test_expired_token_with_tolerance"
-    ];
+  disabledTests = [
+    # Flaky (AssertionError)
+    # >       assert delta <= timedelta(seconds=15)
+    # E       assert datetime.timedelta(seconds=17, microseconds=28239) <= datetime.timedelta(seconds=15)
+    "test_task_options"
+
+    # Flaky / timing sensitive
+    "test_expired_cookie_with_tolerance"
+    "test_expired_token_with_tolerance"
+  ];
 
   meta = {
     description = "Firebase Admin Python SDK";
