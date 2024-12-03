From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] testers.hasPkgConfigModules: Shorten derivation name
Date: Tue, 03 Dec 2024 16:11:13 +0000
Message-ID: <361479.patch.144ea0e22268@nixpkgs.nixlore.dev>
In-Reply-To: <361479@nixpkgs.nixlore.dev>
References: <361479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361479/commits/144ea0e222682d4aeb8b28091d1bfb42734f5dd0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overly long names are annoying, and grab attention that these tests
usually don't need.
Keep it short and sweet.
---
 .../testers/hasPkgConfigModules/tester.nix           | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
index 3d4ded812f75..375599d813fa 100644
--- a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
+++ b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
@@ -1,10 +1,20 @@
 # Static arguments
 { lib, runCommand, pkg-config }:
 
+let
+  genTestName = moduleNames:
+    # An overly long name made the progress bar weird and distraction, and same
+    # for the build log prefix.
+    if lib.length moduleNames > 1 then
+      "modules"
+    else
+      lib.head moduleNames;
+in
+
 # Tester arguments
 { package,
   moduleNames ? package.meta.pkgConfigModules,
-  testName ? "check-pkg-config-${lib.concatStringsSep "-" moduleNames}",
+  testName ? "check-pkg-config-${genTestName moduleNames}",
   version ? package.version or null,
   versionCheck ? false,
 }:
