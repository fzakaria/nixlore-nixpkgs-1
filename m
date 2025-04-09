From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.moto: disable a flaky test
Date: Wed, 09 Apr 2025 04:08:04 +0000
Message-ID: <397274.patch.d3d2d10d1167@nixpkgs.nixlore.dev>
In-Reply-To: <397274@nixpkgs.nixlore.dev>
References: <397274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397274/commits/d3d2d10d1167e4708b8b2307c3eda73016fb151f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test_start_and_fire_timer_decision test case:

- creates a threading.Timer() to fire after 1 second and produce an event;
- sleeps for 1.1 seconds;
- checks that the event happened.

Expecting that threading.Timer() will precisely honor the passed
interval *and* that the machine will be able to complete the scheduled
handler in just 0.1 seconds is not realistic. The test is flaky by
design.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/moto/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index 366004b12cdb..ec8898371c8f 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -354,6 +354,11 @@ buildPythonPackage rec {
 
     # Requires newer botocore version
     "test_dynamodb_with_account_id_routing"
+
+    # Assumes too much about threading.Timer() behavior (that it honors the
+    # timeout precisely and that the thread handler will complete in just 0.1s
+    # from the requested timeout)
+    "test_start_and_fire_timer_decision"
   ];
 
   disabledTestPaths = [
