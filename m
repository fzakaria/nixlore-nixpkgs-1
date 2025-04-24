From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] haskellPackages.{crucible-*,llvm-pretty-bc-flags}: disable tests
Date: Thu, 24 Apr 2025 19:01:21 +0000
Message-ID: <401526.patch.493ccac27cf8@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/493ccac27cf8f97ecca7b0e468c3da3ca6450691
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test suites won't work correctly (or entirely) since some test data is
missing from the released tarballs.
---
 .../haskell-modules/configuration-common.nix  | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 20108c46d032..1b7fc7b1cecb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3107,6 +3107,34 @@ self: super:
     assert super.crucible.version == "0.7.2";
     doJailbreak super.crucible;
 
+  # 2025-04-23: jailbreak to allow megaparsec >= 9.7
+  # 2025-04-23: test data missing from tarball
+  crucible-syntax = doJailbreak (dontCheck super.crucible-syntax);
+  # 2025-04-23: missing test data
+  crucible-debug = overrideCabal (drv: {
+    testFlags = drv.testFlags or [ ] ++ [
+      "-p"
+      (lib.concatStringsSep "&&" [
+        "!/backtrace.txt/"
+        "!/block.txt/"
+        "!/call-basic.txt/"
+        "!/clear.txt/"
+        "!/frame.txt/"
+        "!/load-empty.txt/"
+        "!/obligation-false.txt/"
+        "!/prove-false.txt/"
+        "!/prove-true.txt/"
+        "!/test-data\\/.break.txt/"
+        "!/test-data\\/.reg.txt/"
+        "!/test-data\\/.reg.txt/"
+        "!/test-data\\/.trace.txt/"
+        "!/test-data\\/complete\\/.break.txt/"
+      ])
+    ];
+  }) super.crucible-debug;
+  # 2025-04-23: missing test data
+  llvm-pretty-bc-parser = dontCheck super.llvm-pretty-bc-parser;
+
   # 2025-04-23: Allow bytestring >= 0.12
   # https://github.com/mrkkrp/wave/issues/48
   wave = doJailbreak super.wave;
