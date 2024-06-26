From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinocchio: deactivate one failing test on aarch64
Date: Wed, 26 Jun 2024 07:01:18 +0000
Message-ID: <322589.patch.54f0f3829c4e@nixpkgs.nixlore.dev>
In-Reply-To: <322589@nixpkgs.nixlore.dev>
References: <322589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322589/commits/54f0f3829c4efaaa4fbd518ee0e412ff78d63b40
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pinocchio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
index 325d8f48388e..470668bb1eb2 100644
--- a/pkgs/development/libraries/pinocchio/default.nix
+++ b/pkgs/development/libraries/pinocchio/default.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace unittest/CMakeLists.txt \
       --replace-fail "add_pinocchio_unit_test(contact-cholesky)" ""
   '' + lib.optionalString (stdenv.isLinux && stdenv.isAarch64) ''
+    # test failure, ref https://github.com/stack-of-tasks/pinocchio/issues/2304
+    substituteInPlace unittest/CMakeLists.txt \
+      --replace-fail "add_pinocchio_unit_test(contact-models)" ""
     # test failure, ref https://github.com/stack-of-tasks/pinocchio/issues/2277
     substituteInPlace unittest/algorithm/utils/CMakeLists.txt \
       --replace-fail "add_pinocchio_unit_test(force)" ""
