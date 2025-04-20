From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] tests.hardeningFlags: add tests for strictflexarrays1 & 3 flags
Date: Sun, 20 Apr 2025 22:25:10 +0000
Message-ID: <400408.patch.31e6de5f70a6@nixpkgs.nixlore.dev>
In-Reply-To: <400408@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408/commits/31e6de5f70a69a60cfb0fb143220ffda39060e45
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cc-wrapper/flex-arrays-fortify-example.c  |  33 ++
 pkgs/test/cc-wrapper/hardening.nix            | 371 +++++++++++++++++-
 2 files changed, 399 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/test/cc-wrapper/flex-arrays-fortify-example.c

diff --git a/pkgs/test/cc-wrapper/flex-arrays-fortify-example.c b/pkgs/test/cc-wrapper/flex-arrays-fortify-example.c
new file mode 100644
index 000000000000..3be34eca3aad
--- /dev/null
+++ b/pkgs/test/cc-wrapper/flex-arrays-fortify-example.c
@@ -0,0 +1,33 @@
+/* an example that should be protected by FORTIFY_SOURCE=2 but
+ * only if the appropriate -fstrict-flex-arrays= argument is used
+ * for the corresponding value used for BUFFER_DEF_SIZE
+ */
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+struct buffer_with_header {
+    char header[1];
+    char buffer[BUFFER_DEF_SIZE];
+};
+
+int main(int argc, char *argv[]) {
+    /* use volatile pointer to prevent compiler
+     * using the outer allocation length with a
+     * fortified strcpy, which would throw off
+     * the function-name-sniffing fortify-detecting
+     * approaches
+     */
+    struct buffer_with_header *volatile b = \
+      (struct buffer_with_header *)malloc(sizeof(struct buffer_with_header)+1);
+
+    /* if there are no arguments, skip the write to allow
+     * builds with BUFFER_DEF_SIZE=0 to have a case where
+     * the program passes even with strict protection.
+     */
+    if (argc > 1) {
+        strcpy(b->buffer, argv[1]);
+        puts(b->buffer);
+    }
+    return 0;
+}
diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index 4bb304e4b49e..2124b58d340d 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -37,6 +37,8 @@ let
   f2exampleWithStdEnv = writeCBinWithStdenv ./fortify2-example.c;
   f3exampleWithStdEnv = writeCBinWithStdenv ./fortify3-example.c;
 
+  flexArrF2ExampleWithStdEnv = writeCBinWithStdenv ./flex-arrays-fortify-example.c;
+
   # for when we need a slightly more complicated program
   helloWithStdEnv =
     stdenv': env:
@@ -146,13 +148,15 @@ let
     })
   );
 
+  fortifyExecTest = fortifyExecTestFull true "012345 7" "0123456 7";
+
   # returning a specific exit code when aborting due to a fortify
   # check isn't mandated. so it's better to just ensure that a
   # nonzero exit code is returned when we go a single byte beyond
   # the buffer, with the example programs being designed to be
   # unlikely to genuinely segfault for such a small overflow.
-  fortifyExecTest =
-    testBin:
+  fortifyExecTestFull =
+    expectProtection: saturatedArgs: oneTooFarArgs: testBin:
     runCommand "exec-test"
       {
         buildInputs = [
@@ -164,9 +168,15 @@ let
         (
           export PATH=$HOST_PATH
           echo "Saturated buffer:" # check program isn't completly broken
-          test-bin 012345 7
-          echo "One byte too far:" # eighth byte being the null terminator
-          (! test-bin 0123456 7) || (echo 'Expected failure, but succeeded!' && exit 1)
+          test-bin ${saturatedArgs}
+          echo "One byte too far:" # overflow byte being the null terminator?
+          (
+            ${if expectProtection then "!" else ""} test-bin ${oneTooFarArgs}
+          ) || (
+            echo 'Expected ${if expectProtection then "failure" else "success"}, but ${
+              if expectProtection then "succeeded" else "failed"
+            }!' && exit 1
+          )
         )
         echo "Expected behaviour observed"
         touch $out
@@ -310,6 +320,128 @@ nameDrvAfterAttrName (
           )
         );
 
+    sfa1explicitEnabled =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays1"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+          };
+        })
+        {
+          ignoreFortify = false;
+        };
+
+    # musl implementation is effectively FORTIFY_SOURCE=1-only
+    sfa1explicitEnabledExecTest = brokenIf stdenv.hostPlatform.isMusl (
+      fortifyExecTestFull true "012345" "0123456" (
+        flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays1"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+          };
+        }
+      )
+    );
+
+    sfa1explicitEnabledDoesntProtectDefLen1 =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays1"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=1";
+          };
+        })
+        {
+          ignoreFortify = false;
+          expectFailure = true;
+        };
+
+    # musl implementation is effectively FORTIFY_SOURCE=1-only
+    sfa1explicitEnabledDoesntProtectDefLen1ExecTest = brokenIf stdenv.hostPlatform.isMusl (
+      fortifyExecTestFull false "''" "0" (
+        flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays1"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=1";
+          };
+        }
+      )
+    );
+
+    sfa3explicitEnabledProtectsDefLen1 =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays3"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=1";
+          };
+        })
+        {
+          ignoreFortify = false;
+        };
+
+    # musl implementation is effectively FORTIFY_SOURCE=1-only
+    sfa3explicitEnabledProtectsDefLen1ExecTest = brokenIf stdenv.hostPlatform.isMusl (
+      fortifyExecTestFull true "''" "0" (
+        flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays3"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=1";
+          };
+        }
+      )
+    );
+
+    sfa3explicitEnabledDoesntProtectCorrectFlex =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays3"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=";
+          };
+        })
+        {
+          ignoreFortify = false;
+          expectFailure = true;
+        };
+
+    # musl implementation is effectively FORTIFY_SOURCE=1-only
+    sfa3explicitEnabledDoesntProtectCorrectFlexExecTest = brokenIf stdenv.hostPlatform.isMusl (
+      fortifyExecTestFull false "" "0" (
+        flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays3"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=";
+          };
+        }
+      )
+    );
+
     pieExplicitEnabled = brokenIf stdenv.hostPlatform.isStatic (
       checkTestBin
         (f2exampleWithStdEnv stdenv {
@@ -420,6 +552,99 @@ nameDrvAfterAttrName (
           ignoreFortify = false;
         };
 
+    # musl implementation is effectively FORTIFY_SOURCE=1-only
+    sfa1explicitDisabled = brokenIf stdenv.hostPlatform.isMusl (
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [ "fortify" ];
+          hardeningDisable = [ "strictflexarrays1" ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+          };
+        })
+        {
+          ignoreFortify = false;
+          expectFailure = true;
+        }
+    );
+
+    sfa1explicitDisabledExecTest = fortifyExecTestFull false "012345" "0123456" (
+      flexArrF2ExampleWithStdEnv stdenv {
+        hardeningEnable = [ "fortify" ];
+        hardeningDisable = [ "strictflexarrays1" ];
+        env = {
+          TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+        };
+      }
+    );
+
+    # musl implementation is effectively FORTIFY_SOURCE=1-only
+    sfa1explicitDisabledDisablesSfa3 = brokenIf stdenv.hostPlatform.isMusl (
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays3"
+          ];
+          hardeningDisable = [ "strictflexarrays1" ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=1";
+          };
+        })
+        {
+          ignoreFortify = false;
+          expectFailure = true;
+        }
+    );
+
+    # musl implementation is effectively FORTIFY_SOURCE=1-only
+    sfa1explicitDisabledDisablesSfa3ExecTest = brokenIf stdenv.hostPlatform.isMusl (
+      fortifyExecTestFull false "''" "0" (
+        flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays3"
+          ];
+          hardeningDisable = [ "strictflexarrays1" ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=1";
+          };
+        }
+      )
+    );
+
+    sfa3explicitDisabledDoesntDisableSfa1 =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays1"
+          ];
+          hardeningDisable = [ "strictflexarrays3" ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+          };
+        })
+        {
+          ignoreFortify = false;
+        };
+
+    # musl implementation is effectively FORTIFY_SOURCE=1-only
+    sfa3explicitDisabledDoesntDisableSfa1ExecTest = brokenIf stdenv.hostPlatform.isMusl (
+      fortifyExecTestFull true "012345" "0123456" (
+        flexArrF2ExampleWithStdEnv stdenv {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays1"
+          ];
+          hardeningDisable = [ "strictflexarrays3" ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+          };
+        }
+      )
+    );
+
     pieExplicitDisabled = brokenIf (stdenv.hostPlatform.isMusl && stdenv.cc.isClang) (
       checkTestBin
         (f2exampleWithStdEnv stdenv {
@@ -527,6 +752,90 @@ nameDrvAfterAttrName (
       }
     );
 
+    sfa1StdenvUnsupp =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv
+          (stdenvUnsupport [
+            "strictflexarrays1"
+            "strictflexarrays3"
+          ])
+          {
+            hardeningEnable = [
+              "fortify"
+              "strictflexarrays1"
+            ];
+            env = {
+              TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+            };
+          }
+        )
+        {
+          ignoreFortify = false;
+          expectFailure = true;
+        };
+
+    sfa3StdenvUnsupp =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv (stdenvUnsupport [ "strictflexarrays3" ]) {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays3"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=1";
+          };
+        })
+        {
+          ignoreFortify = false;
+          expectFailure = true;
+        };
+
+    sfa1StdenvUnsuppUnsupportsSfa3 =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv (stdenvUnsupport [ "strictflexarrays1" ]) {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays3"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=1";
+          };
+        })
+        {
+          ignoreFortify = false;
+          expectFailure = true;
+        };
+
+    sfa3StdenvUnsuppDoesntUnsuppSfa1 =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv (stdenvUnsupport [ "strictflexarrays3" ]) {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays1"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+          };
+        })
+        {
+          ignoreFortify = false;
+        };
+
+    # musl implementation is effectively FORTIFY_SOURCE=1-only
+    sfa3StdenvUnsuppDoesntUnsuppSfa1ExecTest = brokenIf stdenv.hostPlatform.isMusl (
+      fortifyExecTestFull true "012345" "0123456" (
+        flexArrF2ExampleWithStdEnv (stdenvUnsupport [ "strictflexarrays3" ]) {
+          hardeningEnable = [
+            "fortify"
+            "strictflexarrays1"
+          ];
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+          };
+        }
+      )
+    );
+
     stackProtectorStdenvUnsupp =
       checkTestBin
         (f2exampleWithStdEnv (stdenvUnsupport [ "stackprotector" ]) {
@@ -630,6 +939,58 @@ nameDrvAfterAttrName (
           expectFailure = true;
         };
 
+    sfa3EnabledEnvEnablesSfa1 =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv stdenv {
+          hardeningDisable = [
+            "strictflexarrays1"
+            "strictflexarrays3"
+          ];
+          postConfigure = ''
+            export NIX_HARDENING_ENABLE="fortify strictflexarrays3"
+          '';
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+          };
+        })
+        {
+          ignoreFortify = false;
+        };
+
+    sfa3EnabledEnvEnablesSfa1ExecTest = fortifyExecTestFull true "012345" "0123456" (
+      f1exampleWithStdEnv stdenv {
+        hardeningDisable = [
+          "strictflexarrays1"
+          "strictflexarrays3"
+        ];
+        postConfigure = ''
+          export NIX_HARDENING_ENABLE="fortify strictflexarrays3"
+        '';
+        env = {
+          TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
+        };
+      }
+    );
+
+    sfa1EnabledEnvDoesntEnableSfa3 =
+      checkTestBin
+        (flexArrF2ExampleWithStdEnv stdenv {
+          hardeningDisable = [
+            "strictflexarrays1"
+            "strictflexarrays3"
+          ];
+          postConfigure = ''
+            export NIX_HARDENING_ENABLE="fortify strictflexarrays1"
+          '';
+          env = {
+            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=1";
+          };
+        })
+        {
+          ignoreFortify = false;
+          expectFailure = true;
+        };
+
     # NIX_HARDENING_ENABLE can't enable an unsupported feature
     stackProtectorUnsupportedEnabledEnv =
       checkTestBin
