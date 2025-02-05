From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] buildPythonPackage: respect and encourage passing doInstallCheck
Date: Wed, 05 Feb 2025 15:17:23 +0000
Message-ID: <379637.patch.38b3cde77725@nixpkgs.nixlore.dev>
In-Reply-To: <379637@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637/commits/38b3cde777257b22d52c4534566b8b3cb2483fba
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/mk-python-derivation.nix           | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 260c0b298fc7..2a6922722863 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -120,7 +120,6 @@ lib.extendMkDerivation {
     "checkInputs"
     "nativeCheckInputs"
     "doCheck"
-    "doInstallCheck"
     "pyproject"
     "format"
     "stdenv"
@@ -142,7 +141,7 @@ lib.extendMkDerivation {
       buildInputs ? [ ],
 
       # Dependencies needed for running the checkPhase.
-      # These are added to buildInputs when doCheck = true.
+      # These are added to buildInputs when doInstallCheck = true.
       checkInputs ? [ ],
       nativeCheckInputs ? [ ],
 
@@ -210,7 +209,7 @@ lib.extendMkDerivation {
 
       meta ? { },
 
-      doCheck ? true,
+      doInstallCheck ? true,
 
       ...
     }@attrs:
@@ -402,7 +401,21 @@ lib.extendMkDerivation {
 
       # Python packages don't have a checkPhase, only an installCheckPhase
       doCheck = false;
-      doInstallCheck = attrs.doCheck or true;
+      doInstallCheck =
+        if attrs ? doCheck then
+          if attrs ? doInstallCheck then
+            let
+              pos = lib.unsafeGetAttrPos "doCheck" attrs;
+            in
+            lib.warn ''
+              buildPythonPackage: $name: Both doInstallCheck and doCheck specified, taking only `doInstallCheck`.
+                The check -> installCheck mapping is being deprecated in favour of specifying the installCheck arguments.
+                At ${pos.file}:${toString pos.line}
+            '' doInstallCheck
+          else
+            attrs.doCheck
+        else
+          doInstallCheck;
       nativeInstallCheckInputs = nativeCheckInputs ++ attrs.nativeInstallCheckInputs or [ ];
       installCheckInputs = checkInputs ++ attrs.installCheckInputs or [ ];
 
@@ -448,19 +461,19 @@ lib.extendMkDerivation {
       # If given use the specified checkPhase, otherwise use the setup hook.
       # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
       installCheckPhase =
-        if lib.defaultTo "" args.checkPhase or null != "" then
-          if lib.defaultTo "" args.installCheckPhase or null != "" then
+        if lib.defaultTo "" attrs.checkPhase or null != "" then
+          if lib.defaultTo "" attrs.installCheckPhase or null != "" then
             lib.warn ''
               buildPythonPackgae: Both `installCheckPhase` and `checkPhase` are specified, taking only `installCheckPhase`.
                 The check -> installCheck mapping is being deprecated in favour of specifying the installCheck arguments.
-            '' args.installCheckPhase
+            '' attrs.installCheckPhase
           else
             lib.replaceStrings
               [ "runHook preCheck\n" "runHook postCheck\n" ]
               [ "runHook preInstallCheck\n" "runHook postInstallCheck\n" ]
               (lib.defaultTo "" attrs.checkPhase or null)
         else
-          lib.defaultTo "" args.installCheckPhase or null;
+          lib.defaultTo "" attrs.installCheckPhase or null;
       preInstallCheck =
         appendToNonEmptyString "\n" (lib.defaultTo "" attrs.preCheck or null)
         + lib.defaultTo "" attrs.preInstallCheck or null
