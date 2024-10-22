From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] nixosTests.nixos-rebuild-specialisations-legacy: init
Date: Tue, 22 Oct 2024 00:12:46 +0000
Message-ID: <350376.patch.7d99f17dcf38@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/7d99f17dcf3865be61361ba6ee5aa4c01b78f9f6
X-GitHub-Login: keatonhasse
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
