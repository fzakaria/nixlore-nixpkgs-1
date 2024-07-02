From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] buildPythonPackage: take installCheck-related arguments directly
Date: Tue, 02 Jul 2024 19:13:04 +0000
Message-ID: <324124.patch.a15db40cf96a@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124/commits/a15db40cf96ab72f752a20470006ffbc68e757bb
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/mk-python-derivation.nix           | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index e6126d889014..526fe0f62aa5 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -105,7 +105,6 @@ let
     "checkInputs"
     "nativeCheckInputs"
     "doCheck"
-    "doInstallCheck"
     "pyproject"
     "format"
     "stdenv"
@@ -123,10 +122,10 @@ in
   # Run-time dependencies for the package
   buildInputs ? [ ],
 
-  # Dependencies needed for running the checkPhase.
-  # These are added to buildInputs when doCheck = true.
-  checkInputs ? [ ],
-  nativeCheckInputs ? [ ],
+  # Dependencies needed for running the installCheckPhase.
+  # These are added to buildInputs when doInstallCheck = true.
+  installCheckInputs ? [ ],
+  nativeInstallCheckInputs ? [ ],
 
   # propagate build dependencies so in case we have A -> B -> C,
   # C can import package A propagated by B
@@ -192,7 +191,7 @@ in
 
   meta ? { },
 
-  doCheck ? true,
+  doInstallCheck ? attrs.doCheck or true,
 
   # Allow passing in a custom stdenv to buildPython*
   stdenv ? python.stdenv,
@@ -361,7 +360,7 @@ let
         )
       ]
       ++ optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-        # This is a test, however, it should be ran independent of the checkPhase and checkInputs
+        # This is a test, however, it should be ran independent of the installCheckPhase and installCheckInputs
         pythonImportsCheckHook
       ]
       ++ optionals (python.pythonAtLeast "3.3") [
@@ -393,9 +392,9 @@ let
 
       # Python packages don't have a checkPhase, only an installCheckPhase
       doCheck = false;
-      doInstallCheck = attrs.doCheck or true;
-      nativeInstallCheckInputs = nativeCheckInputs ++ attrs.nativeInstallCheckInputs or [ ];
-      installCheckInputs = checkInputs ++ attrs.installCheckInputs or [ ];
+      inherit doInstallCheck;
+      nativeInstallCheckInputs = attrs.nativeCheckInputs or [ ] ++ nativeInstallCheckInputs;
+      installCheckInputs = attrs.checkInputs or [ ] ++ installCheckInputs;
 
       inherit dontWrapPythonPrograms;
 
@@ -437,10 +436,11 @@ let
       # If given use the specified checkPhase, otherwise use the setup hook.
       # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
       installCheckPhase =
-        lib.replaceStrings
+        attrs.installCheckPhase or (lib.replaceStrings
           [ "runHook preCheck\n" "runHook postCheck\n" ]
           [ "runHook preInstallCheck\n" "runHook postInstallCheck\n" ]
-          attrs.checkPhase;
+          attrs.checkPhase
+        );
     }
     // optionalAttrs (attrs ? preCheck) {
       preInstallCheck = attrs.preInstallCheck or attrs.preCheck;
