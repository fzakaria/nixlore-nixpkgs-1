From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lixPackageSets.*.lix.passthru.tests.installer: test the correct Lix for real
Date: Sat, 31 May 2025 10:04:31 +0000
Message-ID: <412637.patch.803efcac007d@nixpkgs.nixlore.dev>
In-Reply-To: <412637@nixpkgs.nixlore.dev>
References: <412637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412637/commits/803efcac007dc1eb38b36b851eac15caef4cc1d6
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea how that mistake sneaked into 9685bc5a059b1adf8455bc6c9f54e5b51a60d52a
which was supposed to fix the issue.
---
 nixos/tests/installer.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 56f1b4f19bfb..166eb32090c6 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -722,6 +722,10 @@ let
                   libxml2.bin
                   libxslt.bin
                   nixos-artwork.wallpapers.simple-dark-gray-bottom
+                  (nixos-rebuild-ng.override {
+                    withNgSuffix = false;
+                    withReexec = true;
+                  })
                   ntp
                   perlPackages.ConfigIniFiles
                   perlPackages.FileSlurp
@@ -1110,7 +1114,7 @@ in
   simple = makeInstallerTest "simple" (
     simple-test-config
     // {
-      passthru.override = args: makeInstallerTest "simple" simple-test-config // args;
+      passthru.override = args: makeInstallerTest "simple" (simple-test-config // args);
     }
   );
 
