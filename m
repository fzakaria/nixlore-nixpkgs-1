From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixosTests.rebuild-target-host-legacy: init
Date: Wed, 25 Sep 2024 10:18:45 +0000
Message-ID: <344407.patch.313451b74a94@nixpkgs.nixlore.dev>
In-Reply-To: <344407@nixpkgs.nixlore.dev>
References: <344407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344407/commits/313451b74a947392bdb11507ed3d7a490503b5c2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4f81bf6e5600..fbeeafc169f3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -705,6 +705,11 @@ in {
   nixos-rebuild-install-bootloader = handleTestOn ["x86_64-linux"] ./nixos-rebuild-install-bootloader.nix {};
   nixos-rebuild-specialisations = runTestOn ["x86_64-linux"] ./nixos-rebuild-specialisations.nix;
   nixos-rebuild-target-host = runTest ./nixos-rebuild-target-host.nix;
+  nixos-rebuild-target-host-legacy = runTest {
+    name = mkForce "nixos-rebuild-target-host-legacy";
+    imports = [ ./nixos-rebuild-target-host.nix ];
+    extraBaseModules = { system.apply.enable = false; };
+  };
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixseparatedebuginfod = handleTest ./nixseparatedebuginfod.nix {};
   node-red = handleTest ./node-red.nix {};
