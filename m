From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: use lib.extendDerivation' where appropriate
Date: Thu, 30 Nov 2023 15:19:56 +0000
Message-ID: <271213.patch.61526cdf97be@nixpkgs.nixlore.dev>
In-Reply-To: <271213@nixpkgs.nixlore.dev>
References: <271213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271213/commits/61526cdf97be6a4f0523f1ca90dfda457a5fe7cd
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve the attributes update across overriding using
`lib.extendDerivaiton'`,
instead of plain `lib.extendDerivation`.

Take the Linux kernel package as an example:

```nix
pkgs.linuxPackages.kernel.features
=> { efiBootStub = true; ia32Emulation = true; iwlwifi = true; needsCifsUtils = true; netfilterRPFilter = true; }

\# Before
(pkgs.linuxPackages.kernel.overrideAttrs { }).features
=> error: attribute 'features' missing

\# After
(pkgs.linuxPackages.kernel.overrideAttrs { }).features
=> { efiBootStub = true; ia32Emulation = true; iwlwifi = true; needsCifsUtils = true; netfilterRPFilter = true; }
```
---
 pkgs/development/compilers/cudatoolkit/stdenv.nix | 8 ++++----
 pkgs/development/misc/resholve/resholve-utils.nix | 4 +++-
 pkgs/os-specific/linux/kernel/generic.nix         | 4 +++-
 pkgs/test/cc-wrapper/hardening.nix                | 7 +++++--
 4 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix
index 95e783a682bf..84addb3882a1 100644
--- a/pkgs/development/compilers/cudatoolkit/stdenv.nix
+++ b/pkgs/development/compilers/cudatoolkit/stdenv.nix
@@ -26,8 +26,8 @@ let
   };
   assertCondition = true;
 in
-lib.extendDerivation
-  assertCondition
-  passthruExtra
-  cudaStdenv
+lib.extendDerivation' {
+  condition = assertCondition;
+  passthru = passthruExtra;
+} cudaStdenv
 
diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
index a903b674eb33..7001231cd213 100644
--- a/pkgs/development/misc/resholve/resholve-utils.nix
+++ b/pkgs/development/misc/resholve/resholve-utils.nix
@@ -179,7 +179,9 @@ rec {
       can't readily set LOGLEVEL and such...
     - not sure how this affects multiple outputs
     */
-    lib.extendDerivation true passthru (stdenv.mkDerivation {
+    lib.extendDerivation' {
+      inherit passthru;
+    } (stdenv.mkDerivation {
       src = unresholved;
       inherit version pname;
       buildInputs = [ resholve ];
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index df67005dd816..ff0eda9c5221 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -230,5 +230,7 @@ let
     in [ (nixosTests.kernel-generic.passthru.testsForKernel overridableKernel) ] ++ kernelTests;
   };
 
-  finalKernel = lib.extendDerivation true passthru kernel;
+  finalKernel = lib.extendDerivation' {
+    inherit passthru;
+  } kernel;
 in finalKernel
diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index 41ddaefdfea8..94b265532906 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -31,8 +31,11 @@ let
 
   stdenvUnsupport = additionalUnsupported: stdenv.override {
     cc = stdenv.cc.override {
-      cc = (lib.extendDerivation true {
-        hardeningUnsupportedFlags = (stdenv.cc.cc.hardeningUnsupportedFlags or []) ++ additionalUnsupported;
+      cc = (lib.extendDerivation' {
+        passthru = {
+          hardeningUnsupportedFlags = (stdenv.cc.cc.hardeningUnsupportedFlags or []) ++ additionalUnsupported;
+        };
+        keepOverriders = true;
       } stdenv.cc.cc);
     };
     allowedRequisites = null;
