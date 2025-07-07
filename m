From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/testing: Add test attribute to please discoverTests
Date: Mon, 07 Jul 2025 17:49:38 +0000
Message-ID: <423272.patch.0e326612020a@nixpkgs.nixlore.dev>
In-Reply-To: <423272@nixpkgs.nixlore.dev>
References: <423272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423272/commits/0e326612020a266215f96b1aaf8d5a5d97f39b2f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/run.nix | 5 +++++
 nixos/tests/all-tests.nix | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 752c1e911803..45ab311cfbc4 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -106,6 +106,11 @@ in
     # useful for inspection (debugging / exploration)
     passthru.config = config;
 
+    /**
+      For discoverTests only. Deprecated. Will be removed when discoverTests can be removed from NixOS all-tests.nix.
+    */
+    passthru.test = config.test;
+
     # Docs: nixos/doc/manual/development/writing-nixos-tests.section.md
     /**
       See https://nixos.org/manual/nixos/unstable#sec-override-nixos-test
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0b9b4b095e9d..4fd1c64693ac 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -18,6 +18,8 @@
 with pkgs.lib;
 
 let
+  # TODO: remove when handleTest is gone (make sure nixosTests and nixos/release.nix#tests are unaffected)
+  # TODO: when removing, also deprecate `test` attribute in ../lib/testing/run.nix
   discoverTests =
     val:
     if isAttrs val then
