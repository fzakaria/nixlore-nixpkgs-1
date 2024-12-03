From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] testers.hasPkgConfigModules: Simplify derivation name, use package name
Date: Tue, 03 Dec 2024 16:11:14 +0000
Message-ID: <361479.patch.6eaa9ec8301a@nixpkgs.nixlore.dev>
In-Reply-To: <361479@nixpkgs.nixlore.dev>
References: <361479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361479/commits/6eaa9ec8301a68234db48c914f7c901c270d0a7b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../testers/hasPkgConfigModules/tester.nix           | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
index 375599d813fa..5b3e6a397f82 100644
--- a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
+++ b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
@@ -1,20 +1,10 @@
 # Static arguments
 { lib, runCommand, pkg-config }:
 
-let
-  genTestName = moduleNames:
-    # An overly long name made the progress bar weird and distraction, and same
-    # for the build log prefix.
-    if lib.length moduleNames > 1 then
-      "modules"
-    else
-      lib.head moduleNames;
-in
-
 # Tester arguments
 { package,
   moduleNames ? package.meta.pkgConfigModules,
-  testName ? "check-pkg-config-${genTestName moduleNames}",
+  testName ? "check-pkg-config-${package.pname or package.name}",
   version ? package.version or null,
   versionCheck ? false,
 }:
