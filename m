From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixosTests.nixos-rebuild-specialisations-legacy: init
Date: Wed, 25 Sep 2024 10:18:46 +0000
Message-ID: <344407.patch.d0b30777a24d@nixpkgs.nixlore.dev>
In-Reply-To: <344407@nixpkgs.nixlore.dev>
References: <344407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344407/commits/d0b30777a24dc7a327ab4f11d024a73eed50ac8b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fbeeafc169f3..c01401b7e044 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -704,6 +704,11 @@ in {
   nixos-generate-config = handleTest ./nixos-generate-config.nix {};
   nixos-rebuild-install-bootloader = handleTestOn ["x86_64-linux"] ./nixos-rebuild-install-bootloader.nix {};
   nixos-rebuild-specialisations = runTestOn ["x86_64-linux"] ./nixos-rebuild-specialisations.nix;
+  nixos-rebuild-specialisations-legacy = runTestOn ["x86_64-linux"] {
+    name = mkForce "nixos-rebuild-specialisations-legacy";
+    imports = [ ./nixos-rebuild-specialisations.nix ];
+    extraBaseModules = { system.apply.enable = false; };
+  };
   nixos-rebuild-target-host = runTest ./nixos-rebuild-target-host.nix;
   nixos-rebuild-target-host-legacy = runTest {
     name = mkForce "nixos-rebuild-target-host-legacy";
