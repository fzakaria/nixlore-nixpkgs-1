From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cc-wrapper hardeningFlags tests: add tests for ibt
Date: Sun, 11 Aug 2024 11:30:58 +0000
Message-ID: <333895.patch.ffad99195d3a@nixpkgs.nixlore.dev>
In-Reply-To: <333895@nixpkgs.nixlore.dev>
References: <333895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333895/commits/ffad99195d3a9a8222733d9f17b9e988a8480183
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

includes tests covering use of ibt/shadowstack/pacret together
as they have overlapping compiler flags on both x86_64 and
aarch64 creating some potential for conflict
---
 pkgs/test/cc-wrapper/hardening.nix | 109 +++++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)

diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index 9ab7e26ba0ca..5863383a4b37 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -4,6 +4,7 @@
 , runCommandWith
 , runCommandCC
 , bintools
+, linkFarm
 , hello
 , debian-devscripts
 }:
@@ -159,6 +160,16 @@ let
     instructionPresenceTest "pacret" "\\bpaciasp\\b" testBin expectFailure
   );
 
+  # can't really use as a negative test because gcc at least freely
+  # includes endbr instructions whether or not we've asked for them.
+  ibtInstrTest = testBin: expectFailure: if stdenv.isAarch64
+    then overridePlatforms [ "aarch64-linux" ] (
+      instructionPresenceTest "ibt" "\\bbti\\b" testBin expectFailure
+    )
+    else overridePlatforms [ "x86_64-linux" ] (
+      instructionPresenceTest "ibt" "\\bendbr(32|64)\\b" testBin expectFailure
+    );
+
   elfNoteTest = label: pattern: testBin: expectFailure: runCommand "${label}-elf-note-test" {
     nativeBuildInputs = [
       bintools
@@ -182,6 +193,20 @@ let
     elfNoteTest "shadowstack" "\\bSHSTK\\b" testBin expectFailure
   ));
 
+  ibtElfNoteTest = testBin: expectFailure: brokenIf stdenv.hostPlatform.isMusl (if stdenv.isAarch64
+    then overridePlatforms [ "aarch64-linux" ] (
+      elfNoteTest "ibt" "\\bBTI\\b" testBin expectFailure
+    )
+    else overridePlatforms [ "x86_64-linux" ] (
+      elfNoteTest "ibt" "\\bIBT\\b" testBin expectFailure
+    )
+  );
+
+  ibtTest = testBin: linkFarm "ibt-test" {
+    instr-test = ibtInstrTest testBin false;
+    elf-note-test = ibtElfNoteTest testBin false;
+  };
+
 in nameDrvAfterAttrName ({
   bindNowExplicitEnabled = brokenIf stdenv.hostPlatform.isStatic (checkTestBin (f2exampleWithStdEnv stdenv {
     hardeningEnable = [ "bindnow" ];
@@ -252,10 +277,50 @@ in nameDrvAfterAttrName ({
     hardeningEnable = [ "pacret" ];
   }) false;
 
+  pacRetExplicitEnabledIbtExplicitDisabled = pacRetTest (helloWithStdEnv stdenv {
+    hardeningEnable = [ "pacret" ];
+    hardeningDisable = [ "ibt" ];
+  }) false;
+
+  pacRetExplicitEnabledIbtExplicitEnabled = pacRetTest (helloWithStdEnv stdenv {
+    hardeningEnable = [ "pacret" "ibt" ];
+  }) false;
+
   shadowStackExplicitEnabled = shadowStackTest (f1exampleWithStdEnv stdenv {
     hardeningEnable = [ "shadowstack" ];
   }) false;
 
+  shadowStackExplicitEnabledIbtExplicitDisabled = shadowStackTest (f1exampleWithStdEnv stdenv {
+    hardeningEnable = [ "shadowstack" ];
+    hardeningDisable = [ "ibt" ];
+  }) false;
+
+  shadowStackExplicitEnabledIbtExplicitEnabled = shadowStackTest (f1exampleWithStdEnv stdenv {
+    hardeningEnable = [ "shadowstack" "ibt" ];
+  }) false;
+
+  ibtExplicitEnabled = ibtTest (helloWithStdEnv stdenv {
+    hardeningEnable = [ "ibt" ];
+  });
+
+  ibtExplicitEnabledPacRetExplicitDisabled = ibtTest (helloWithStdEnv stdenv {
+    hardeningEnable = [ "ibt" ];
+    hardeningDisable = [ "pacret" ];
+  });
+
+  ibtExplicitEnabledPacRetExplicitEnabled = ibtTest (helloWithStdEnv stdenv {
+    hardeningEnable = [ "ibt" "pacret" ];
+  });
+
+  ibtExplicitEnabledShadowStackExplicitDisabled = ibtTest (helloWithStdEnv stdenv {
+    hardeningEnable = [ "ibt" ];
+    hardeningDisable = [ "shadowstack" ];
+  });
+
+  ibtExplicitEnabledShadowStackExplicitEnabled = ibtTest (helloWithStdEnv stdenv {
+    hardeningEnable = [ "ibt" "shadowstack" ];
+  });
+
   bindNowExplicitDisabled = checkTestBin (f2exampleWithStdEnv stdenv {
     hardeningDisable = [ "bindnow" ];
   }) {
@@ -327,10 +392,50 @@ in nameDrvAfterAttrName ({
     hardeningDisable = [ "pacret" ];
   }) true;
 
+  pacRetExplicitDisabledIbtExplicitDisabled = pacRetTest (f1exampleWithStdEnv stdenv {
+    hardeningDisable = [ "pacret" "ibt" ];
+  }) true;
+
+  pacRetExplicitDisabledIbtExplicitEnabled = pacRetTest (f1exampleWithStdEnv stdenv {
+    hardeningDisable = [ "pacret" ];
+    hardeningEnable = [ "ibt" ];
+  }) true;
+
   shadowStackExplicitDisabled = shadowStackTest (f1exampleWithStdEnv stdenv {
     hardeningDisable = [ "shadowstack" ];
   }) true;
 
+  shadowStackExplicitDisabledIbtExplicitDisabled = shadowStackTest (f1exampleWithStdEnv stdenv {
+    hardeningDisable = [ "shadowstack" "ibt" ];
+  }) true;
+
+  shadowStackExplicitDisabledIbtExplicitEnabled = shadowStackTest (f1exampleWithStdEnv stdenv {
+    hardeningDisable = [ "shadowstack" ];
+    hardeningEnable = [ "ibt" ];
+  }) true;
+
+  ibtExplicitDisabled = ibtElfNoteTest (helloWithStdEnv stdenv {
+    hardeningDisable = [ "ibt" ];
+  }) true;
+
+  ibtExplicitDisabledPacRetExplicitDisabled = ibtElfNoteTest (helloWithStdEnv stdenv {
+    hardeningDisable = [ "ibt" "pacret" ];
+  }) true;
+
+  ibtExplicitDisabledPacRetExplicitEnabled = ibtElfNoteTest (helloWithStdEnv stdenv {
+    hardeningDisable = [ "ibt" ];
+    hardeningEnable = [ "pacret" ];
+  }) true;
+
+  ibtExplicitDisabledShadowStackExplicitDisabled = ibtElfNoteTest (helloWithStdEnv stdenv {
+    hardeningDisable = [ "ibt" "shadowstack" ];
+  }) true;
+
+  ibtExplicitDisabledShadowStackExplicitEnabled = ibtElfNoteTest (helloWithStdEnv stdenv {
+    hardeningDisable = [ "ibt" ];
+    hardeningEnable = [ "shadowstack" ];
+  }) true;
+
   # most flags can't be "unsupported" by compiler alone and
   # binutils doesn't have an accessible hardeningUnsupportedFlags
   # mechanism, so can only test a couple of flags through altered
@@ -540,4 +645,8 @@ in {
   allExplicitDisabledShadowStack = shadowStackTest (f1exampleWithStdEnv stdenv {
     hardeningDisable = [ "all" ];
   }) true;
+
+  allExplicitDisabledIBT = ibtElfNoteTest (helloWithStdEnv stdenv {
+    hardeningDisable = [ "all" ];
+  }) true;
 }))
