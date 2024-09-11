From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lib.modules: Use user option prefix instead of optionMeta declaration prefix
Date: Wed, 11 Sep 2024 14:01:50 +0000
Message-ID: <341199.patch.a578a34c8b16@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199/commits/a578a34c8b1691026ef2c8f37a833630aa6b3d62
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like cheating, but it works out much better for the
error messages:

    nix-repl> :p (evalModules { modules = [ {
        options.foo = mkOption { };
        options._module.optionMeta.wonk = mkOption { };
      } ]; }).options.foo.meta
    error: The option `options.foo.meta.wonk' was accessed but has no value defined. Try setting the option.
---
 lib/modules.nix      | 2 +-
 lib/tests/modules.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 842645e3252d..13292c1ed0c5 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -843,7 +843,7 @@ let
           # The option path. Although the things we're checking happen to be options,
           # that's not what we're checking against, and that's what the prefix is
           # about. The checkable options are more like _file, and we'll make use of that.
-          prefix = [ "_modules" "optionMeta" ];
+          prefix = [ "options" ] ++ opt.loc ++ [ "meta" ];
           modules =
             [
               { options = _module.optionMeta or { }; }
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index ef3ec7cfffc6..950afba9653a 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -149,7 +149,7 @@ checkConfigError '.*This can happen if you e.g. declared your options in .types.
 checkConfigError '.*A definition for option .bad. is not of type .non-empty .list of .submodule...\.' config.bad ./error-nonEmptyListOf-submodule.nix
 
 checkConfigOutput '^true$' options.foo.meta.required ./option-meta.nix
-checkConfigError '.*The option ._modules\.optionMeta\.reuired. does not exist.*' options.undeclared.meta.reuired ./option-meta.nix
+checkConfigError '.*The option .options\.undeclared\.meta\.reuired. does not exist.*' options.undeclared.meta.reuired ./option-meta.nix
 checkConfigError '.*option-meta\.nix:[0-9]+:[0-9]+.: false' options.undeclared.meta.reuired ./option-meta.nix
 
 # types.attrTag
