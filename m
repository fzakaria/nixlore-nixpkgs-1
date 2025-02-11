From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/49] haskellPackages.morpheus-graphql: fix build
Date: Tue, 11 Feb 2025 20:13:54 +0000
Message-ID: <381264.patch.b0f132514f56@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/b0f132514f569b751b8d7a0060e06f1c636e5a9d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They all need the same medicine.
---
 .../haskell-modules/configuration-common.nix  | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9903e009e761..ba2465d04d1c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2186,17 +2186,15 @@ self: super: {
   }) super.json-to-haskell;
   # https://github.com/fieldstrength/aeson-deriving/issues/5
   aeson-deriving = dontCheck super.aeson-deriving;
-  # https://github.com/morpheusgraphql/morpheus-graphql/issues/660
-  morpheus-graphql-core = overrideCabal (drv: {
-    testFlags = [
-      "-p" "!/field.unexpected-value/&&!/field.missing-field/&&!/argument.unexpected-value/&&!/argument.missing-field/"
-    ] ++ drv.testFlags or [];
-  }) super.morpheus-graphql-core;
-  morpheus-graphql = overrideCabal (drv: {
-    testFlags = [
-      "-p" "!/Test Rendering/"
-    ] ++ drv.testFlags or [];
-  }) super.morpheus-graphql;
+
+  # 2025-02-11: Too strict bounds on tasty < 1.5, all of the below.
+  morpheus-graphql-app = doJailbreak super.morpheus-graphql-app;
+  morpheus-graphql-client = doJailbreak super.morpheus-graphql-client;
+  morpheus-graphql-core = doJailbreak super.morpheus-graphql-core;
+  morpheus-graphql-server = doJailbreak super.morpheus-graphql-server;
+  morpheus-graphql-tests = doJailbreak super.morpheus-graphql-tests;
+  morpheus-graphql = doJailbreak super.morpheus-graphql;
+
   drunken-bishop = doJailbreak super.drunken-bishop;
   # https://github.com/SupercedeTech/dropbox-client/issues/1
   dropbox = overrideCabal (drv: {
