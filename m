From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] testers.nixosTest: Move warning and add link
Date: Wed, 06 Mar 2024 23:42:07 +0000
Message-ID: <293891.patch.4e543778c443@nixpkgs.nixlore.dev>
In-Reply-To: <293891@nixpkgs.nixlore.dev>
References: <293891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293891/commits/4e543778c4434b18f312622b86b513b9dc3f6111
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way ofborg doesn't see it and fail.
Unfortunately, it will cause more warnings than it otherwise
would, if multiple tests are evaluated in one go.
---
 pkgs/build-support/testers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index c2eda4e716ed..342d37462ad8 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -118,7 +118,6 @@
        * make sense for this evaluation of Nixpkgs.
        */
       nixosTesting =
-        lib.warn "testers.nixosTest is deprecated. Use testers.runNixOSTest instead."
         (import ../../../nixos/lib/testing-python.nix {
           inherit (stdenv.hostPlatform) system;
           inherit pkgs;
@@ -136,6 +135,7 @@
             else test;
           calledTest = lib.toFunction loadedTest pkgs;
         in
+          lib.warn "testers.nixosTest is deprecated. Use testers.runNixOSTest instead. See https://nixos.org/manual/nixpkgs/unstable/#tester-runNixOSTest"
           nixosTesting.simpleTest calledTest;
 
   hasPkgConfigModule =
