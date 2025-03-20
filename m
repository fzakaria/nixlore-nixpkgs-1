From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] beets: disable flaky tests on darwin
Date: Thu, 20 Mar 2025 00:07:44 +0000
Message-ID: <391408.patch.053988ccc619@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/053988ccc61903db30fddecdde3f8e368457e73d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75bddc6a8fb8257d4397837b0f07385167fb5758)
---
 pkgs/tools/audio/beets/common.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index 145055caf6e0..ed070d8fb4d5 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   src,
   version,
   fetchpatch,
@@ -166,10 +167,19 @@ python3Packages.buildPythonApplication {
 
   __darwinAllowLocalNetworking = true;
 
-  disabledTestPaths = disabledTestPaths ++ [
-    # touches network
-    "test/plugins/test_aura.py"
-  ];
+  disabledTestPaths =
+    disabledTestPaths
+    ++ [
+      # touches network
+      "test/plugins/test_aura.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Flaky: several tests fail randomly with:
+      # if not self._poll(timeout):
+      #   raise Empty
+      #   _queue.Empty
+      "test/plugins/test_player.py"
+    ];
   disabledTests = disabledTests ++ [
     # beets.ui.UserError: unknown command 'autobpm'
     "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_import"
