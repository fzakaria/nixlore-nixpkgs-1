From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.showOptionParent: init
Date: Fri, 03 Jan 2025 11:26:38 +0000
Message-ID: <370561.patch.05147cf7b60e@nixpkgs.nixlore.dev>
In-Reply-To: <370561@nixpkgs.nixlore.dev>
References: <370561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370561/commits/05147cf7b60eff89eb3be7947e0fe0a98f4f724c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix            |  2 +-
 lib/options.nix            | 34 ++++++++++++++++++++++++++++++++++
 lib/tests/modules.sh       |  2 ++
 lib/tests/modules/misc.nix | 16 ++++++++++++++++
 4 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/misc.nix

diff --git a/lib/default.nix b/lib/default.nix
index 849d6ce8f9d6..db9192f2d51e 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -151,7 +151,7 @@ let
       getValues getFiles
       optionAttrSetToDocList optionAttrSetToDocList'
       scrubOptionValue literalExpression literalExample
-      showOption showOptionWithDefLocs showFiles
+      showOption showOptionParent showOptionWithDefLocs showFiles
       unknownModule mkOption mkPackageOption mkPackageOptionMD
       literalMD;
     inherit (self.types) isType setType defaultTypeMerge defaultFunctor
diff --git a/lib/options.nix b/lib/options.nix
index 5b22b1b37b86..db4b44f35066 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -432,6 +432,40 @@ rec {
         then part
         else lib.strings.escapeNixIdentifier part;
     in (concatStringsSep ".") (map escapeOptionPart parts);
+
+  /**
+    Show the option path, except for the last `n` elements.
+
+    This can be used to refer to groups of options in documentation.
+
+    # Inputs
+
+    - `opt`: The option path.
+
+    - `n`: The number of elements to exclude from the end.
+
+    # Example
+
+    ```nix
+    showOptionParent config.services.foo.settings.bar 1
+    => "services.foo.settings"
+    ```
+
+    ```nix
+    mkOption {
+      type = types.str;
+      description = "The settings file for foo.";
+      default = tomlFormat.generate "foo.toml" opt.settings.value;
+      defaultText = lib.literalMD ''
+        Generated TOML file based on `${showOptionParent opt.settings.bar 1}`
+      '';
+    }
+    ```
+
+   */
+  showOptionParent = opt: n:
+    showOption (lib.dropEnd n opt);
+
   showFiles = files: concatStringsSep " and " (map (f: "`${f}'") files);
 
   showDefs = defs: concatMapStrings (def:
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index beb191aed0c1..78c222ddb6ba 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -139,6 +139,8 @@ checkConfigOutput '^true$' config.assertion ./gvariant.nix
 
 checkConfigOutput '"ok"' config.result ./specialArgs-lib.nix
 
+checkConfigOutput '"ok"' config.result ./misc.nix
+
 # https://github.com/NixOS/nixpkgs/pull/131205
 # We currently throw this error already in `config`, but throwing in `config.wrong1` would be acceptable.
 checkConfigError 'It seems as if you.re trying to declare an option by placing it into .config. rather than .options.' config.wrong1 ./error-mkOption-in-config.nix
diff --git a/lib/tests/modules/misc.nix b/lib/tests/modules/misc.nix
new file mode 100644
index 000000000000..ee108c072b07
--- /dev/null
+++ b/lib/tests/modules/misc.nix
@@ -0,0 +1,16 @@
+{ config, lib, options, ... }:
+
+{
+  options = {
+    result = lib.mkOption { };
+  };
+
+  config.result =
+    assert options._module.args.loc == [ "_module" "args" ];
+    assert lib.showOption options._module.args.loc == "_module.args";
+    assert lib.showOptionParent options._module.args.loc 1 == "_module";
+    assert lib.showOptionParent options._module.args.loc 2 == "";
+    assert lib.showOptionParent options._module.args.loc 3 == "";
+    "ok";
+
+}
