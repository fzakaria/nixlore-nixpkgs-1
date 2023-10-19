From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/activation/test: check that the path to forbidden dependencies is shown
Date: Thu, 19 Oct 2023 11:47:29 +0000
Message-ID: <262047.patch.ff7ebe73618d@nixpkgs.nixlore.dev>
In-Reply-To: <262047@nixpkgs.nixlore.dev>
References: <262047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262047/commits/ff7ebe73618dbfd8da5fd41ad849cf3014f3769e
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/test.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/test.nix b/nixos/modules/system/activation/test.nix
index 8cf000451c6e..6b4bc3b8ad29 100644
--- a/nixos/modules/system/activation/test.nix
+++ b/nixos/modules/system/activation/test.nix
@@ -2,6 +2,7 @@
 , nixos
 , expect
 , testers
+, runCommand
 }:
 let
   node-forbiddenDependencies-fail = nixos ({ ... }: {
@@ -21,7 +22,14 @@ let
     boot.loader.grub.enable = false;
   });
 in
-lib.recurseIntoAttrs {
+lib.recurseIntoAttrs rec {
   test-forbiddenDependencies-fail = testers.testBuildFailure node-forbiddenDependencies-fail.config.system.build.toplevel;
+  # The build log for the system with the forbidden dependency should
+  # show the path to the dependency, via the etc derivation.
+  test-forbiddenDependencies-fail-message = runCommand "check-failure-message" {} ''
+    grep ${node-forbiddenDependencies-fail.config.system.build.etc} ${test-forbiddenDependencies-fail}/testBuildFailure.log
+    grep ${expect.dev} ${test-forbiddenDependencies-fail}/testBuildFailure.log
+    touch $out
+  '';
   test-forbiddenDependencies-succeed = node-forbiddenDependencies-succeed.config.system.build.toplevel;
 }
