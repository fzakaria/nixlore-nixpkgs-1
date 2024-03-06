From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doc/testers: Edit deprecation warning for nixosTest
Date: Wed, 06 Mar 2024 23:42:06 +0000
Message-ID: <293891.patch.4e69ce4a7ac4@nixpkgs.nixlore.dev>
In-Reply-To: <293891@nixpkgs.nixlore.dev>
References: <293891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293891/commits/4e69ce4a7ac4b328e06d37da0db4f9551239a213
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Sidhion <DanielSidhion@users.noreply.github.com>
---
 doc/build-helpers/testers.chapter.md | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 2e5e8ce7a26c..c6ccc9a62bed 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -239,12 +239,16 @@ pkgs.testers.runNixOSTest ({ lib, ... }: {
 
 ## `nixosTest` {#tester-nixosTest}
 
-This function is deprecated in favor of [`runNixOSTest`](#tester-runNixOSTest). The reason why it's bad is that when you pass it a function, it is invoked via `callPackage`. This is somewhat incompatible with the module system and running cross-platform:
-  - The choice of packages is ambiguous when the VM host platform is not Linux. `nixosTest` could in theory pick either:
+:::{.warning}
+This function is deprecated in favor of [`runNixOSTest`](#tester-runNixOSTest).
+The reason why it's bad is that when you pass it a function, it is invoked via `callPackage`.
+This is somewhat incompatible with the module system and running cross-platform:
+  - The choice of packages is ambiguous when the VM host platform is not Linux.
+    `nixosTest` could in theory pick either:
     - `hostPkgs` for packages to run on the VM host
     - or `config.node.pkgs` for packages that run in one of the VMs
   - The return value of the passed function should have been a module, but `nixosTest` does not actually allow that.
-
+:::
 Run a NixOS VM network test using this evaluation of Nixpkgs.
 
 NOTE: This function is primarily for external use. NixOS itself uses `make-test-python.nix` directly. Packages defined in Nixpkgs [reuse NixOS tests via `nixosTests`, plural](#ssec-nixos-tests-linking).
