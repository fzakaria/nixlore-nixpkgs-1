From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/54] haskell-modules/configuration-common: clean up some comments
Date: Mon, 05 May 2025 12:40:31 +0000
Message-ID: <404362.patch.893e0a5f22e3@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/893e0a5f22e3c93bbe523b611d4cf2c95c02784d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some outdated comments removed, otherwise moved above their related
line.
---
 .../haskell-modules/configuration-common.nix         | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 604a2bcca531..73934ef3f22d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1287,8 +1287,8 @@ self: super:
   dhall-yaml = self.generateOptparseApplicativeCompletions [ "dhall-to-yaml-ng" "yaml-to-dhall" ] (
     doJailbreak super.dhall-yaml
   ); # bytestring <0.12, text<2.1
+  # 2025-02-14: see also https://github.com/dhall-lang/dhall-haskell/issues/2638
   dhall-bash = doJailbreak super.dhall-bash; # bytestring <0.12, text <2.1
-  # see also https://github.com/dhall-lang/dhall-haskell/issues/2638
 
   # musl fixes
   # dontCheck: use of non-standard strptime "%s" which musl doesn't support; only used in test
@@ -1712,14 +1712,11 @@ self: super:
   # So let's not go there and just disable the tests altogether.
   hspec-core = dontCheck super.hspec-core;
 
-  # - Deps are required during the build for testing and also during execution,
-  #   so add them to build input and also wrap the resulting binary so they're in
-  #   PATH.
-  # - Patch can be removed on next package set bump (for v0.2.11)
-
-  # 2023-06-26: Test failure: https://hydra.nixos.org/build/225081865
   update-nix-fetchgit =
     let
+      # Deps are required during the build for testing and also during execution,
+      # so add them to build input and also wrap the resulting binary so they're in
+      # PATH.
       deps = [
         pkgs.git
         pkgs.nix
@@ -1727,6 +1724,7 @@ self: super:
       ];
     in
     lib.pipe super.update-nix-fetchgit [
+      # 2023-06-26: Test failure: https://hydra.nixos.org/build/225081865
       dontCheck
       (self.generateOptparseApplicativeCompletions [ "update-nix-fetchgit" ])
       (overrideCabal (drv: {
