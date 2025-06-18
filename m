From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.pytestCheckHook: add tests.*-source-module-mismatched
Date: Wed, 18 Jun 2025 13:02:31 +0000
Message-ID: <417836.patch.c595128f3dfb@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836/commits/c595128f3dfbb68f8894403c70fd90dc15352ac4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix       | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 26d5ed0e4b60..962f8f9c5af1 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -182,7 +182,7 @@ in
           objprint = objprint.overridePythonAttrs (previousPythonAttrs: {
             pname = "test-pytestCheckHook-objprint-${previousPythonAttrs.pname}";
           });
-          # Test Python package pypck, whose source module is defined under the project root instead of src/
+          # Test Python package pypck, whose source module directory is defined under the project root instead of src/
           pypck = pypck.overridePythonAttrs (previousPythonAttrs: {
             pname = "test-pytestCheckHook-pypck-${previousPythonAttrs.pname}";
           });
@@ -325,6 +325,21 @@ in
             ]
             ++ previousPythonAttrs.enabledTestPaths or [ ];
           });
+          # Check if the test cases use the installed modules instead of the source modules
+          objprint-source-module-mismatched = objprint.overridePythonAttrs (previousPythonAttrs: {
+            preCheck = previousPythonAttrs.preCheck or "" + ''
+              rm -r src/objprint
+              mkdir src/objprint
+              touch src/objprint/__init__.py
+            '';
+          });
+          pypck-source-module-mismatched = pypck.overridePythonAttrs (previousPythonAttrs: {
+            preCheck = previousPythonAttrs.preCheck or "" + ''
+              rm -r pypck
+              mkdir pypck
+              touch pypck/__init__.py
+            '';
+          });
         };
       };
     } ./pytest-check-hook.sh
