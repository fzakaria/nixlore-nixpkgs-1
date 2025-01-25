From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.amazonka{,-*}: build with latest source from github
Date: Sat, 25 Jan 2025 02:12:13 +0000
Message-ID: <376564.patch.a761d45ca2e1@nixpkgs.nixlore.dev>
In-Reply-To: <376564@nixpkgs.nixlore.dev>
References: <376564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376564/commits/a761d45ca2e13e0e61bb1e92142fa2a94f697722
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current hackage version is outdated, but there is working unreleased source code on github. Once https://github.com/brendanhay/amazonka/issues/1001 is completed, these patches can be removed
---
 .../haskell-modules/configuration-common.nix  | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e18092bbd6ee..96238b3041f6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3114,3 +3114,27 @@ in
     ];
   gogol = assert super.gogol.version == "0.5.0"; setGogolSourceRoot "lib/gogol" super.gogol;
 } // gogolServiceOverrides)
+
+# Amazonka Packages
+# 2025-01-24: use latest source files from github, as the hackage release is outdated, https://github.com/brendanhay/amazonka/issues/1001
+// (
+let
+  amazonkaSrc = pkgs.fetchFromGitHub {
+    owner = "brendanhay";
+    repo = "amazonka";
+    rev = "f3a7fca02fdbb832cc348e991983b1465225d50c";
+    sha256 = "sha256-u+R+4WeCd16X8H2dkDHzD3nOLsvsTB0lLNUsbRT23aE=";
+  };
+  setAmazonkaSourceRoot = dir: drv: (overrideSrc { version = "2.0"; src = amazonkaSrc + "/${dir}"; }) drv;
+  isAmazonkaService = name: lib.hasPrefix "amazonka-" name && name != "amazonka-test";
+  amazonkaServices = lib.filter isAmazonkaService (lib.attrNames super);
+  amazonkaServiceOverrides = (lib.genAttrs amazonkaServices (name: lib.pipe super.${name} [(setAmazonkaSourceRoot "lib/services/${name}") doJailbreak]));
+in
+amazonkaServiceOverrides // {
+  amazonka-core = assert super.amazonka-core.version == "2.0"; lib.pipe
+    super.amazonka-core
+    [ (setAmazonkaSourceRoot "lib/amazonka-core")
+      (addBuildDepends [ self.microlens self.microlens-contra self.microlens-pro ])
+    ];
+  amazonka = assert super.amazonka.version == "2.0"; setAmazonkaSourceRoot "lib/amazonka" (doJailbreak super.amazonka);
+})
