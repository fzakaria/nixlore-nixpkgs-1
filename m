From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aliases: warnOnInstantiate all aliases if `config.warnAliases=true`
Date: Sat, 07 Jun 2025 06:02:50 +0000
Message-ID: <414658.patch.3b5db57fc30a@nixpkgs.nixlore.dev>
In-Reply-To: <414658@nixpkgs.nixlore.dev>
References: <414658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414658/commits/3b5db57fc30a4d96cde8bc12358ced21c07f68ac
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md |  3 ++
 pkgs/top-level/aliases.nix           | 51 ++++++++++++++++++++++++++--
 pkgs/top-level/config.nix            | 17 ++++++++++
 3 files changed, 68 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 02b08039812b..26a322b2e961 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -9,6 +9,9 @@
   and newer series. However, embedded chips without LSX (Loongson SIMD eXtension), such as 2K0300 SoC, are not
   supported. `pkgsCross.loongarch64-linux-embedded` can be used to build software and systems for these platforms.
 
+- Package aliases now print a warning when used. This behaviour is controlled with the new `config.warnAliases`
+  which by default is `true`.
+
 ## Backward Incompatibilities {#sec-nixpkgs-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ad3a3f833c86..8e7d4eec9e3a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1,4 +1,4 @@
-lib: self: _super:
+lib': self: _super:
 
 ### Deprecated aliases - for backward compatibility
 ### Please maintain this list in ASCIIbetical ordering.
@@ -209,14 +209,59 @@ let
     n: alias:
     if builtins.hasAttr n _super then throw "Alias ${n} is still in all-packages.nix" else alias;
 
+  # `config.warnAliases` machinery
+  # These are no-ops when warnAliases=false
+
+  selfWithAliasWarningNames =
+    if _super.config.warnAliases then
+      lib.mapAttrs (
+        name: package:
+        if lib.isDerivation package then
+          # smuggle the attribute name of each package
+          package // { __aliasWarningAttrName = name; }
+        else
+          package
+      ) self
+    else
+      self;
+
+  addAliasWarnOnInstantiate =
+    if _super.config.warnAliases then
+      name: alias:
+      if !alias ? __aliasWarningAttrName then
+        alias
+      else
+        # our lib.warnOnInstantiate override also removes __aliasWarningAttrName
+        lib.warnOnInstantiate "'${name}' has been renamed to/replaced by '${alias.__aliasWarningAttrName}'"
+          alias
+    else
+      name: alias: alias;
+
+  lib = lib'.extend (
+    final: prev:
+    lib'.optionalAttrs _super.config.warnAliases {
+      # make warnOnInstantiate also remove __aliasWarningAttrName
+      # to enable tailoring alias warnings without producing double warnings
+      warnOnInstantiate =
+        message: package:
+        prev.warnOnInstantiate message (prev.removeAttrs package [ "__aliasWarningAttrName" ]);
+    }
+  );
+
   mapAliases =
     aliases:
     lib.mapAttrs (
-      n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
+      name: alias:
+      addAliasWarnOnInstantiate name (
+        removeDistribute (removeRecurseForDerivations (checkInPkgs name alias))
+      )
     ) aliases;
 in
 
-with self;
+with selfWithAliasWarningNames;
+let
+  pkgs = selfWithAliasWarningNames;
+in
 
 mapAliases {
   # Added 2018-07-16 preserve, reason: forceSystem should not be used directly in Nixpkgs.
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 840c4e03e92d..0e35ce604e7a 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -101,6 +101,23 @@ let
       '';
     };
 
+    warnAliases = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to show warnings when accessing aliases.
+
+        While it is true by default it is perfectly okay to disable
+        this. For example it make sense to disable alias warnings when
+        running `nix search`.
+
+        This is a tool to gently let you know which attributes in your code
+        are aliases. Projects that aren't Nixpkgs should however be cautious
+        of instantly removing all usages of aliases, as migrating too soon
+        can break compatibility with the stable Nixpkgs releases.
+      '';
+    };
+
     allowUnfree = mkOption {
       type = types.bool;
       default = false;
