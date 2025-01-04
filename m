From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.modules: Explain infinite recursion through module argument and config
Date: Sat, 04 Jan 2025 20:42:55 +0000
Message-ID: <370967.patch.1d99ade87cb6@nixpkgs.nixlore.dev>
In-Reply-To: <370967@nixpkgs.nixlore.dev>
References: <370967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370967/commits/1d99ade87cb62e4f9eb2eaa5b017d86a5b8a8392
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                               | 26 ++++++++++++++++++-
 lib/tests/modules.sh                          |  3 +++
 .../error-context-module-argument-failing.nix |  5 ++++
 3 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/error-context-module-argument-failing.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index de3ea2c350cf..f92c9782221a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -500,6 +500,30 @@ let
 
   applyModuleArgs = key: f: args@{ config, ... }:
     let
+      # Should we add this context to the selection of `_module.args` too?
+      # Triggering at that point seems much less common, and accomodating that
+      # scenario complicates the already long error message. That said, I wonder
+      # if `config` isn't already strict in `_module` defs and decls...
+      # Let's keep it simple for now.
+      config' =
+        name:
+          builtins.addErrorContext
+            ''
+              *risky* while evaluating the module fixpoint, `config`
+
+              Note that the module structure and `imports` fundamentally can not depend on the module fixpoint!
+              An argument `${name}` was not provided externally through .specialArgs., so we try to load it from the module fixpoint...
+              If the following message is "infinite recursion", this was the cause, and possible solutions include:
+              - Perhaps ${name /* unquoted for simplicity */} was misspelled.
+              - Make sure that the module was loaded into the right context.
+              - Provide the argument externally through `specialArgs`.
+              - Structure the module such that the top level attribute set and special attributes like `config`, `imports` and `config._module.args` do not refer to `${name}`.
+                (Except perhaps in a deeper structure, like a more deeply nested attribute, or a `mkIf` condition.)${
+                  # Remove after 25.11.
+                  optionalString (! lib.oldestSupportedReleaseIsAtLeast 2505) "\n\nThe above explanation is new. If it is inaccurate or out of place, please report a minimal example in a Nixpkgs issue and ping the Module System maintainers." }
+            ''
+            config;
+
       # Module arguments are resolved in a strict manner when attribute set
       # deconstruction is used.  As the arguments are now defined with the
       # config._module.args option, the strictness used on the attribute
@@ -515,7 +539,7 @@ let
       context = name: ''while evaluating the module argument `${name}' in "${key}":'';
       extraArgs = mapAttrs (name: _:
         addErrorContext (context name)
-          (args.${name} or config._module.args.${name})
+          (args.${name} or (config' name)._module.args.${name})
       ) (functionArgs f);
 
       # Note: we append in the opposite order such that we can add an error
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 39a4aeb2c97b..2e012d217f10 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -323,6 +323,9 @@ checkConfigOutput '^true$' "$@" ./define-_module-args-custom.nix
 set -- "$@" ./define-_module-args-custom.nix ./import-custom-arg.nix
 checkConfigError 'while evaluating the module argument .*custom.* in .*import-custom-arg.nix.*:' "$@"
 checkConfigError 'infinite recursion encountered' "$@"
+# Make sure the error context for the `config` fixpoint is not triggered
+checkConfigNotError '\*risky\* while evaluating the module fixpoint.*custom. was not provided externally through .specialArgs., so I will now attempt to load it from the module fixpoint' config.result ./error-context-module-argument-failing.nix
+checkConfigError 'while evaluating the module argument .custom.' config.result ./error-context-module-argument-failing.nix
 
 # Check _module.check.
 set -- config.enable ./declare-enable.nix ./define-enable.nix ./define-attrsOfSub-foo.nix
diff --git a/lib/tests/modules/error-context-module-argument-failing.nix b/lib/tests/modules/error-context-module-argument-failing.nix
new file mode 100644
index 000000000000..57f99cb33e7f
--- /dev/null
+++ b/lib/tests/modules/error-context-module-argument-failing.nix
@@ -0,0 +1,5 @@
+{ lib, custom, ... }: {
+  options.result = lib.mkOption {};
+  config._module.args.custom = throw "gotcha123";
+  config.result = custom;
+}
