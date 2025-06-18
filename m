From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.pytestCheckHook: tests: set dontCheckPythonMetadata = true
Date: Wed, 18 Jun 2025 13:02:32 +0000
Message-ID: <417836.patch.9351f6a8b1c6@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836/commits/9351f6a8b1c6cf79b63d10195dff6994ec6769af
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding pname fails python metadata check.
---
 .../interpreters/python/hooks/default.nix     | 317 +++++++++---------
 1 file changed, 164 insertions(+), 153 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 962f8f9c5af1..1683561d4ec5 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -169,7 +169,7 @@ in
       testers,
       objprint,
       pypck,
-    }:
+    }@deps:
     makePythonHook {
       name = "pytest-check-hook";
       propagatedBuildInputs = [ pytest ];
@@ -177,170 +177,181 @@ in
         inherit pythonCheckInterpreter;
       };
       passthru = {
-        tests = {
-          # Test Python package objprint
-          objprint = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-objprint-${previousPythonAttrs.pname}";
-          });
-          # Test Python package pypck, whose source module directory is defined under the project root instead of src/
-          pypck = pypck.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-pypck-${previousPythonAttrs.pname}";
-          });
-          disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-disabledTests-${previousPythonAttrs.pname}";
-            disabledTests = [
-              "test_print"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          disabledTests-expression = objprint.overridePythonAttrs (previousPythonAttrs: {
-            __structuredAttrs = true;
-            pname = "test-pytestCheckHook-disabledTests-expression-${previousPythonAttrs.pname}";
-            disabledTests = [
-              "TestBasic and test_print"
-              "test_str"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          disabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-disabledTestPaths-${previousPythonAttrs.pname}";
-            disabledTestPaths = [
-              "tests/test_basic.py"
-            ]
-            ++ previousPythonAttrs.disabledTestPaths or [ ];
-          });
-          disabledTestPaths-nonexistent = testers.testBuildFailure (
-            objprint.overridePythonAttrs (previousPythonAttrs: {
-              pname = "test-pytestCheckHook-disabledTestPaths-nonexistent-${previousPythonAttrs.pname}";
+        tests =
+          let
+            objprint = deps.objprint.overridePythonAttrs (previousPythonAttrs: {
+              # Overriding pname fails this check
+              dontCheckPythonMetadata = true;
+            });
+            pypck = deps.pypck.overridePythonAttrs (previousPythonAttrs: {
+              # Overriding pname fails this check
+              dontCheckPythonMetadata = true;
+            });
+          in
+          {
+            # Test Python package objprint
+            objprint = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-objprint-${previousPythonAttrs.pname}";
+            });
+            # Test Python package pypck, whose source module directory is defined under the project root instead of src/
+            pypck = pypck.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-pypck-${previousPythonAttrs.pname}";
+            });
+            disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-disabledTests-${previousPythonAttrs.pname}";
+              disabledTests = [
+                "test_print"
+              ]
+              ++ previousPythonAttrs.disabledTests or [ ];
+            });
+            disabledTests-expression = objprint.overridePythonAttrs (previousPythonAttrs: {
+              __structuredAttrs = true;
+              pname = "test-pytestCheckHook-disabledTests-expression-${previousPythonAttrs.pname}";
+              disabledTests = [
+                "TestBasic and test_print"
+                "test_str"
+              ]
+              ++ previousPythonAttrs.disabledTests or [ ];
+            });
+            disabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-disabledTestPaths-${previousPythonAttrs.pname}";
+              disabledTestPaths = [
+                "tests/test_basic.py"
+              ]
+              ++ previousPythonAttrs.disabledTestPaths or [ ];
+            });
+            disabledTestPaths-nonexistent = testers.testBuildFailure (
+              objprint.overridePythonAttrs (previousPythonAttrs: {
+                pname = "test-pytestCheckHook-disabledTestPaths-nonexistent-${previousPythonAttrs.pname}";
+                disabledTestPaths = [
+                  "tests/test_foo.py"
+                ]
+                ++ previousPythonAttrs.disabledTestPaths or [ ];
+              })
+            );
+            disabledTestPaths-item = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-disabledTestPaths-item-${previousPythonAttrs.pname}";
               disabledTestPaths = [
-                "tests/test_foo.py"
+                "tests/test_basic.py::TestBasic"
               ]
               ++ previousPythonAttrs.disabledTestPaths or [ ];
-            })
-          );
-          disabledTestPaths-item = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-disabledTestPaths-item-${previousPythonAttrs.pname}";
-            disabledTestPaths = [
-              "tests/test_basic.py::TestBasic"
-            ]
-            ++ previousPythonAttrs.disabledTestPaths or [ ];
-          });
-          disabledTestPaths-glob = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-disabledTestPaths-glob-${previousPythonAttrs.pname}";
-            disabledTestPaths = [
-              "tests/test_obj*.py"
-            ]
-            ++ previousPythonAttrs.disabledTestPaths or [ ];
-          });
-          disabledTestPaths-glob-nonexistent = testers.testBuildFailure (
-            objprint.overridePythonAttrs (previousPythonAttrs: {
-              pname = "test-pytestCheckHook-disabledTestPaths-glob-nonexistent-${previousPythonAttrs.pname}";
+            });
+            disabledTestPaths-glob = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-disabledTestPaths-glob-${previousPythonAttrs.pname}";
               disabledTestPaths = [
-                "tests/test_foo*.py"
+                "tests/test_obj*.py"
               ]
               ++ previousPythonAttrs.disabledTestPaths or [ ];
-            })
-          );
-          enabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTests-${previousPythonAttrs.pname}";
-            enabledTests = [
-              "TestBasic"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          enabledTests-expression = objprint.overridePythonAttrs (previousPythonAttrs: {
-            __structuredAttrs = true;
-            pname = "test-pytestCheckHook-enabledTests-expression-${previousPythonAttrs.pname}";
-            enabledTests = [
-              "TestBasic and test_print"
-              "test_str"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          enabledTests-disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTests-disabledTests-${previousPythonAttrs.pname}";
-            enabledTests = [
-              "TestBasic"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-            disabledTests = [
-              "test_print"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          enabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests/test_basic.py"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-          });
-          enabledTestPaths-nonexistent = testers.testBuildFailure (
-            objprint.overridePythonAttrs (previousPythonAttrs: {
-              pname = "test-pytestCheckHook-enabledTestPaths-nonexistent-${previousPythonAttrs.pname}";
+            });
+            disabledTestPaths-glob-nonexistent = testers.testBuildFailure (
+              objprint.overridePythonAttrs (previousPythonAttrs: {
+                pname = "test-pytestCheckHook-disabledTestPaths-glob-nonexistent-${previousPythonAttrs.pname}";
+                disabledTestPaths = [
+                  "tests/test_foo*.py"
+                ]
+                ++ previousPythonAttrs.disabledTestPaths or [ ];
+              })
+            );
+            enabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-enabledTests-${previousPythonAttrs.pname}";
+              enabledTests = [
+                "TestBasic"
+              ]
+              ++ previousPythonAttrs.disabledTests or [ ];
+            });
+            enabledTests-expression = objprint.overridePythonAttrs (previousPythonAttrs: {
+              __structuredAttrs = true;
+              pname = "test-pytestCheckHook-enabledTests-expression-${previousPythonAttrs.pname}";
+              enabledTests = [
+                "TestBasic and test_print"
+                "test_str"
+              ]
+              ++ previousPythonAttrs.disabledTests or [ ];
+            });
+            enabledTests-disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-enabledTests-disabledTests-${previousPythonAttrs.pname}";
+              enabledTests = [
+                "TestBasic"
+              ]
+              ++ previousPythonAttrs.disabledTests or [ ];
+              disabledTests = [
+                "test_print"
+              ]
+              ++ previousPythonAttrs.disabledTests or [ ];
+            });
+            enabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-enabledTestPaths-${previousPythonAttrs.pname}";
               enabledTestPaths = [
-                "tests/test_foo.py"
+                "tests/test_basic.py"
               ]
               ++ previousPythonAttrs.enabledTestPaths or [ ];
-            })
-          );
-          enabledTestPaths-dir = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-dir-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-          });
-          enabledTestPaths-dir-disabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-dir-disabledTestPaths-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-            disabledTestPaths = [
-              "tests/test_basic.py"
-            ]
-            ++ previousPythonAttrs.disabledTestPaths or [ ];
-          });
-          enabledTestPaths-glob = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-glob-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests/test_obj*.py"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-          });
-          enabledTestPaths-glob-nonexistent = testers.testBuildFailure (
-            objprint.overridePythonAttrs (previousPythonAttrs: {
-              pname = "test-pytestCheckHook-enabledTestPaths-glob-nonexistent-${previousPythonAttrs.pname}";
+            });
+            enabledTestPaths-nonexistent = testers.testBuildFailure (
+              objprint.overridePythonAttrs (previousPythonAttrs: {
+                pname = "test-pytestCheckHook-enabledTestPaths-nonexistent-${previousPythonAttrs.pname}";
+                enabledTestPaths = [
+                  "tests/test_foo.py"
+                ]
+                ++ previousPythonAttrs.enabledTestPaths or [ ];
+              })
+            );
+            enabledTestPaths-dir = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-enabledTestPaths-dir-${previousPythonAttrs.pname}";
               enabledTestPaths = [
-                "tests/test_foo*.py"
+                "tests"
               ]
               ++ previousPythonAttrs.enabledTestPaths or [ ];
-            })
-          );
-          enabledTestPaths-item = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-item-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests/test_basic.py::TestBasic"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-          });
-          # Check if the test cases use the installed modules instead of the source modules
-          objprint-source-module-mismatched = objprint.overridePythonAttrs (previousPythonAttrs: {
-            preCheck = previousPythonAttrs.preCheck or "" + ''
-              rm -r src/objprint
-              mkdir src/objprint
-              touch src/objprint/__init__.py
-            '';
-          });
-          pypck-source-module-mismatched = pypck.overridePythonAttrs (previousPythonAttrs: {
-            preCheck = previousPythonAttrs.preCheck or "" + ''
-              rm -r pypck
-              mkdir pypck
-              touch pypck/__init__.py
-            '';
-          });
-        };
+            });
+            enabledTestPaths-dir-disabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-enabledTestPaths-dir-disabledTestPaths-${previousPythonAttrs.pname}";
+              enabledTestPaths = [
+                "tests"
+              ]
+              ++ previousPythonAttrs.enabledTestPaths or [ ];
+              disabledTestPaths = [
+                "tests/test_basic.py"
+              ]
+              ++ previousPythonAttrs.disabledTestPaths or [ ];
+            });
+            enabledTestPaths-glob = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-enabledTestPaths-glob-${previousPythonAttrs.pname}";
+              enabledTestPaths = [
+                "tests/test_obj*.py"
+              ]
+              ++ previousPythonAttrs.enabledTestPaths or [ ];
+            });
+            enabledTestPaths-glob-nonexistent = testers.testBuildFailure (
+              objprint.overridePythonAttrs (previousPythonAttrs: {
+                pname = "test-pytestCheckHook-enabledTestPaths-glob-nonexistent-${previousPythonAttrs.pname}";
+                enabledTestPaths = [
+                  "tests/test_foo*.py"
+                ]
+                ++ previousPythonAttrs.enabledTestPaths or [ ];
+              })
+            );
+            enabledTestPaths-item = objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-enabledTestPaths-item-${previousPythonAttrs.pname}";
+              enabledTestPaths = [
+                "tests/test_basic.py::TestBasic"
+              ]
+              ++ previousPythonAttrs.enabledTestPaths or [ ];
+            });
+            # Check if the test cases use the installed modules instead of the source modules
+            objprint-source-module-mismatched = objprint.overridePythonAttrs (previousPythonAttrs: {
+              preCheck = previousPythonAttrs.preCheck or "" + ''
+                rm -r src/objprint
+                mkdir src/objprint
+                touch src/objprint/__init__.py
+              '';
+            });
+            pypck-source-module-mismatched = pypck.overridePythonAttrs (previousPythonAttrs: {
+              preCheck = previousPythonAttrs.preCheck or "" + ''
+                rm -r pypck
+                mkdir pypck
+                touch pypck/__init__.py
+              '';
+            });
+          };
       };
     } ./pytest-check-hook.sh
   ) { };
