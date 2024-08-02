From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix: add withNixDebug overrideable
Date: Fri, 02 Aug 2024 15:00:36 +0000
Message-ID: <331794.patch.e363eff1ccd5@nixpkgs.nixlore.dev>
In-Reply-To: <331794@nixpkgs.nixlore.dev>
References: <331794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331794/commits/e363eff1ccd5e16098deba83aea4099b2b780327
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was produced by running the following script in the nixpkgs root:

```nix
let
  pkgs = import ./. { };
  inherit (pkgs) stdenv lib git nixVersions;
  derivationsOnly =
    name: value:
    let
      result = builtins.tryEval value;
    in
    result.success && lib.isDerivation result.value;
  derivations = lib.unique (lib.attrValues (lib.filterAttrs derivationsOnly nixVersions));
in
map (
  package:
  stdenv.mkDerivation {
    name = "set-NIX_DEBUG-on-${package.name}.patch";
    inherit (package) src;
    nativeBuildInputs = [ git ];
    buildPhase = ''
      export HOME=$(mktemp -d)
      git init .
      git add -A .
      git config --global user.email "nixpkgs"
      git config --global user.name "nixpkgs"
      git commit -m "initial"

      grep -r -l -Z -e 'env."NIX_LOG_FD".*"2"' src | \
        xargs -0 sed -i '/NIX_LOG_FD.*2/a \    env["NIX_DEBUG"] = "@NIX_DEBUG@";'
    '';

    installPhase = ''
      git diff | sed '/index/d' > $out
    '';
  }
) derivations
```
---
 pkgs/tools/package-management/nix/common.nix  | 19 ++++++++++++++++---
 pkgs/tools/package-management/nix/default.nix |  7 +++++++
 .../patches/set-NIX_DEBUG-on-nix-2.18.patch   | 11 +++++++++++
 .../patches/set-NIX_DEBUG-on-nix-2.19.patch   | 11 +++++++++++
 .../patches/set-NIX_DEBUG-on-nix-2.20.patch   | 11 +++++++++++
 .../patches/set-NIX_DEBUG-on-nix-2.21.patch   | 11 +++++++++++
 .../patches/set-NIX_DEBUG-on-nix-2.22.patch   | 11 +++++++++++
 .../patches/set-NIX_DEBUG-on-nix-2.23.patch   | 11 +++++++++++
 .../patches/set-NIX_DEBUG-on-nix-2.3.patch    | 11 +++++++++++
 9 files changed, 100 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.18.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.19.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.20.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.21.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.22.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.23.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.3.patch

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index e98371a1e757..c8d6675035b2 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -5,6 +5,7 @@
 , hash ? null
 , src ? fetchFromGitHub { owner = "NixOS"; repo = "nix"; rev = version; inherit hash; }
 , patches ? [ ]
+, withNixDebugPatch ? null
 , maintainers ? with lib.maintainers; [ eelco lovesegfault artturin ]
 , self_attribute_name
 }@args:
@@ -71,6 +72,7 @@ in
 , rapidcheck
 , Security
 , sqlite
+, substitute
 , util-linuxMinimal
 , xz
 
@@ -78,6 +80,9 @@ in
 , enableStatic ? stdenv.hostPlatform.isStatic
 , withAWS ? !enableStatic && (stdenv.isLinux || stdenv.isDarwin), aws-sdk-cpp
 , withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp, libseccomp
+# If non-`null`, the string value is what the environment variable `NIX_DEBUG`
+# is set to when building any derivation. See the Nixpkgs manual for more.
+, withNixDebug ? null
 
 , confDir
 , stateDir
@@ -86,14 +91,22 @@ in
   # passthru tests
 , pkgsi686Linux
 , runCommand
-}: let
-self = stdenv.mkDerivation {
+}:
+assert lib.assertMsg ((withNixDebug != null) -> (withNixDebugPatch != null)) "Setting `withNixDebug` means `withNixDebugPatch` patch must be specified.";
+let self = stdenv.mkDerivation {
   pname = "nix";
 
   version = "${version}${suffix}";
   VERSION_SUFFIX = suffix;
 
-  inherit src patches;
+  inherit src;
+
+  patches = patches ++ lib.optionals (withNixDebug != null) [
+    (substitute {
+      src = withNixDebugPatch;
+      substitutions = [ "--subst-var-by" "NIX_DEBUG" (toString withNixDebug) ];
+    })
+  ];
 
   outputs =
     [ "out" "dev" ]
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index ea09b41ba1ea..c4be9eea2310 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -140,6 +140,7 @@ in lib.makeExtensible (self: ({
     patches = [
       patch-monitorfdhup
     ];
+    withNixDebugPatch = ./patches/set-NIX_DEBUG-on-nix-2.3.patch;
     self_attribute_name = "nix_2_3";
     maintainers = with lib.maintainers; [ flokli ];
   }).override { boehmgc = boehmgc-nix_2_3; }).overrideAttrs {
@@ -152,36 +153,42 @@ in lib.makeExtensible (self: ({
     version = "2.18.5";
     hash = "sha256-xEcYQuJz6DjdYfS6GxIYcn8U+3Hgopne3CvqrNoGguQ=";
     self_attribute_name = "nix_2_18";
+    withNixDebugPatch = ./patches/set-NIX_DEBUG-on-nix-2.18.patch;
   };
 
   nix_2_19 = common {
     version = "2.19.6";
     hash = "sha256-XT5xiwOLgXf+TdyOjbJVOl992wu9mBO25WXHoyli/Tk=";
     self_attribute_name = "nix_2_19";
+    withNixDebugPatch = ./patches/set-NIX_DEBUG-on-nix-2.19.patch;
   };
 
   nix_2_20 = common {
     version = "2.20.8";
     hash = "sha256-M2tkMtjKi8LDdNLsKi3IvD8oY/i3rtarjMpvhybS3WY=";
     self_attribute_name = "nix_2_20";
+    withNixDebugPatch = ./patches/set-NIX_DEBUG-on-nix-2.20.patch;
   };
 
   nix_2_21 = common {
     version = "2.21.4";
     hash = "sha256-c6nVZ0pSrfhFX3eVKqayS+ioqyAGp3zG9ZPO5rkXFRQ=";
     self_attribute_name = "nix_2_21";
+    withNixDebugPatch = ./patches/set-NIX_DEBUG-on-nix-2.21.patch;
   };
 
   nix_2_22 = common {
     version = "2.22.3";
     hash = "sha256-l04csH5rTWsK7eXPWVxJBUVRPMZXllFoSkYFTq/i8WU=";
     self_attribute_name = "nix_2_22";
+    withNixDebugPatch = ./patches/set-NIX_DEBUG-on-nix-2.22.patch;
   };
 
   nix_2_23 = common {
     version = "2.23.3";
     hash = "sha256-lAoLGVIhRFrfgv7wcyduEkyc83QKrtsfsq4of+WrBeg=";
     self_attribute_name = "nix_2_23";
+    withNixDebugPatch = ./patches/set-NIX_DEBUG-on-nix-2.23.patch;
   };
 
   git = (common rec {
diff --git a/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.18.patch b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.18.patch
new file mode 100644
index 000000000000..4a8b2a766e8f
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.18.patch
@@ -0,0 +1,11 @@
+diff --git a/src/libstore/build/local-derivation-goal.cc b/src/libstore/build/local-derivation-goal.cc
+--- a/src/libstore/build/local-derivation-goal.cc
++++ b/src/libstore/build/local-derivation-goal.cc
+@@ -1165,6 +1165,7 @@ void LocalDerivationGoal::initEnv()
+        may change that in the future. So tell the builder which file
+        descriptor to use for that. */
+     env["NIX_LOG_FD"] = "2";
++    env["NIX_DEBUG"] = "@NIX_DEBUG@";
+ 
+     /* Trigger colored output in various tools. */
+     env["TERM"] = "xterm-256color";
diff --git a/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.19.patch b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.19.patch
new file mode 100644
index 000000000000..9d64bbf0e1f0
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.19.patch
@@ -0,0 +1,11 @@
+diff --git a/src/libstore/build/local-derivation-goal.cc b/src/libstore/build/local-derivation-goal.cc
+--- a/src/libstore/build/local-derivation-goal.cc
++++ b/src/libstore/build/local-derivation-goal.cc
+@@ -1184,6 +1184,7 @@ void LocalDerivationGoal::initEnv()
+        may change that in the future. So tell the builder which file
+        descriptor to use for that. */
+     env["NIX_LOG_FD"] = "2";
++    env["NIX_DEBUG"] = "@NIX_DEBUG@";
+ 
+     /* Trigger colored output in various tools. */
+     env["TERM"] = "xterm-256color";
diff --git a/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.20.patch b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.20.patch
new file mode 100644
index 000000000000..f9034f2ffdb1
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.20.patch
@@ -0,0 +1,11 @@
+diff --git a/src/libstore/build/local-derivation-goal.cc b/src/libstore/build/local-derivation-goal.cc
+--- a/src/libstore/build/local-derivation-goal.cc
++++ b/src/libstore/build/local-derivation-goal.cc
+@@ -1186,6 +1186,7 @@ void LocalDerivationGoal::initEnv()
+        may change that in the future. So tell the builder which file
+        descriptor to use for that. */
+     env["NIX_LOG_FD"] = "2";
++    env["NIX_DEBUG"] = "@NIX_DEBUG@";
+ 
+     /* Trigger colored output in various tools. */
+     env["TERM"] = "xterm-256color";
diff --git a/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.21.patch b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.21.patch
new file mode 100644
index 000000000000..f1fc51dee54f
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.21.patch
@@ -0,0 +1,11 @@
+diff --git a/src/libstore/build/local-derivation-goal.cc b/src/libstore/build/local-derivation-goal.cc
+--- a/src/libstore/build/local-derivation-goal.cc
++++ b/src/libstore/build/local-derivation-goal.cc
+@@ -1187,6 +1187,7 @@ void LocalDerivationGoal::initEnv()
+        may change that in the future. So tell the builder which file
+        descriptor to use for that. */
+     env["NIX_LOG_FD"] = "2";
++    env["NIX_DEBUG"] = "@NIX_DEBUG@";
+ 
+     /* Trigger colored output in various tools. */
+     env["TERM"] = "xterm-256color";
diff --git a/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.22.patch b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.22.patch
new file mode 100644
index 000000000000..305f3333bdd5
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.22.patch
@@ -0,0 +1,11 @@
+diff --git a/src/libstore/unix/build/local-derivation-goal.cc b/src/libstore/unix/build/local-derivation-goal.cc
+--- a/src/libstore/unix/build/local-derivation-goal.cc
++++ b/src/libstore/unix/build/local-derivation-goal.cc
+@@ -1189,6 +1189,7 @@ void LocalDerivationGoal::initEnv()
+        may change that in the future. So tell the builder which file
+        descriptor to use for that. */
+     env["NIX_LOG_FD"] = "2";
++    env["NIX_DEBUG"] = "@NIX_DEBUG@";
+ 
+     /* Trigger colored output in various tools. */
+     env["TERM"] = "xterm-256color";
diff --git a/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.23.patch b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.23.patch
new file mode 100644
index 000000000000..be36f222940c
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.23.patch
@@ -0,0 +1,11 @@
+diff --git a/src/libstore/unix/build/local-derivation-goal.cc b/src/libstore/unix/build/local-derivation-goal.cc
+--- a/src/libstore/unix/build/local-derivation-goal.cc
++++ b/src/libstore/unix/build/local-derivation-goal.cc
+@@ -1191,6 +1191,7 @@ void LocalDerivationGoal::initEnv()
+        may change that in the future. So tell the builder which file
+        descriptor to use for that. */
+     env["NIX_LOG_FD"] = "2";
++    env["NIX_DEBUG"] = "@NIX_DEBUG@";
+ 
+     /* Trigger colored output in various tools. */
+     env["TERM"] = "xterm-256color";
diff --git a/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.3.patch b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.3.patch
new file mode 100644
index 000000000000..9f201c942b47
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/set-NIX_DEBUG-on-nix-2.3.patch
@@ -0,0 +1,11 @@
+diff --git a/src/libstore/build.cc b/src/libstore/build.cc
+--- a/src/libstore/build.cc
++++ b/src/libstore/build.cc
+@@ -2543,6 +2543,7 @@ void DerivationGoal::initEnv()
+        may change that in the future. So tell the builder which file
+        descriptor to use for that. */
+     env["NIX_LOG_FD"] = "2";
++    env["NIX_DEBUG"] = "@NIX_DEBUG@";
+ 
+     /* Trigger colored output in various tools. */
+     env["TERM"] = "xterm-256color";
