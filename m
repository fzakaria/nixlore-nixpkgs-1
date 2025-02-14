From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.textual: skip flaky tests also on linux
Date: Fri, 14 Feb 2025 11:03:35 +0000
Message-ID: <382008.patch.7cb04b0d9b34@nixpkgs.nixlore.dev>
In-Reply-To: <382008@nixpkgs.nixlore.dev>
References: <382008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382008/commits/7cb04b0d9b34d0ef3d16c2369ce332b6e3c32c1d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual/default.nix          | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index ec4513f5e7d2..d730ddc3f23c 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -59,15 +59,14 @@ buildPythonPackage rec {
     tree-sitter
   ];
 
-  disabledTestPaths =
-    [
-      # Snapshot tests require syrupy<4
-      "tests/snapshot_tests/test_snapshots.py"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # RuntimeError: There is no current event loop in thread 'MainThread'.
-      "tests/test_focus.py"
-    ];
+  disabledTestPaths = [
+    # Snapshot tests require syrupy<4
+    "tests/snapshot_tests/test_snapshots.py"
+
+    # Flaky
+    # RuntimeError: There is no current event loop in thread 'MainThread'.
+    "tests/test_focus.py"
+  ];
 
   disabledTests =
     [
