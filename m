From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] nixos/tests: don't include switch-to-configuration in DUT by default
Date: Sun, 08 Sep 2024 05:30:13 +0000
Message-ID: <340445.patch.4cfbbb3c1ded@nixpkgs.nixlore.dev>
In-Reply-To: <340445@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445/commits/4cfbbb3c1ded303eccb09d53319dfb1cd862bfdc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nixos-test-base.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing/nixos-test-base.nix b/nixos/lib/testing/nixos-test-base.nix
index d76a25361f8c..65fe15c6162e 100644
--- a/nixos/lib/testing/nixos-test-base.nix
+++ b/nixos/lib/testing/nixos-test-base.nix
@@ -3,7 +3,7 @@
 # even in `inheritParentConfig = false` specialisations.
 { lib, ... }:
 let
-  inherit (lib) mkForce;
+  inherit (lib) mkDefault mkForce;
 in
 {
   imports = [
@@ -22,6 +22,11 @@ in
         label = mkForce "test";
       };
     }
-
+    ({ config, ... }: {
+      # Don't pull in switch-to-configuration by default, except when specialisations are involved.
+      # This is mostly a Hydra optimization, so we don't rebuild all the tests every time switch-to-configuration-ng changes.
+      key = "no-switch-to-configuration";
+      system.switch.enable = mkDefault (config.isSpecialisation || config.specialisation != {});
+    })
   ];
 }
