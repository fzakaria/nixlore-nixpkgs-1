From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxManualConfig: Use a pure-Nix readConfig
Date: Tue, 09 Apr 2024 10:10:58 +0000
Message-ID: <302802.patch.b80b496d47df@nixpkgs.nixlore.dev>
In-Reply-To: <302802@nixpkgs.nixlore.dev>
References: <302802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302802/commits/b80b496d47df93ec46e5eb722bbdcdd273a1cd33
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a pure-Nix implementation to parse the configfile so that IFD can be
avoided in many cases.
---
 .../linux/kernel/manual-config.nix            | 21 +++++++--------
 pkgs/os-specific/linux/kernel/read-config.nix | 26 +++++++++++++++++++
 2 files changed, 36 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/read-config.nix

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index baf0231f13e1..1ab253b0af6b 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -8,15 +8,7 @@ let
   lib_ = lib;
   stdenv_ = stdenv;
 
-  readConfig = configfile: import (runCommand "config.nix" {} ''
-    echo "{" > "$out"
-    while IFS='=' read key val; do
-      [ "x''${key#CONFIG_}" != "x$key" ] || continue
-      no_firstquote="''${val#\"}";
-      echo '  "'"$key"'" = "'"''${no_firstquote%\"}"'";' >> "$out"
-    done < "${configfile}"
-    echo "}" >> $out
-  '').outPath;
+  readConfig = import ./read-config.nix { inherit lib; };
 in lib.makeOverridable ({
   # The kernel version
   version,
@@ -35,7 +27,7 @@ in lib.makeOverridable ({
   configfile,
   # Manually specified nixexpr representing the config
   # If unspecified, this will be autodetected from the .config
-  config ? lib.optionalAttrs allowImportFromDerivation (readConfig configfile),
+  config ? null,
   # Custom seed used for CONFIG_GCC_PLUGIN_RANDSTRUCT if enabled. This is
   # automatically extended with extra per-version and per-config values.
   randstructSeed ? "",
@@ -57,6 +49,13 @@ let
   inherit (lib)
     hasAttr getAttr optional optionals optionalString optionalAttrs maintainers platforms;
 
+  canReadConfig = allowImportFromDerivation || (builtins.getContext (builtins.toString configfile)) == {};
+
+  configReal =
+    if config == null
+    then optionalAttrs canReadConfig (readConfig configfile)
+    else config;
+
   drvAttrs = config_: kernelConf: kernelPatches: configfile:
     let
       config = let attrName = attr: "CONFIG_" + attr; in {
@@ -372,7 +371,7 @@ in
 assert lib.versionOlder version "5.8" -> libelf != null;
 assert lib.versionAtLeast version "5.8" -> elfutils != null;
 
-stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPatches configfile) // {
+stdenv.mkDerivation ((drvAttrs configReal stdenv.hostPlatform.linux-kernel kernelPatches configfile) // {
   pname = "linux";
   inherit version;
 
diff --git a/pkgs/os-specific/linux/kernel/read-config.nix b/pkgs/os-specific/linux/kernel/read-config.nix
new file mode 100644
index 000000000000..19543a04aa79
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/read-config.nix
@@ -0,0 +1,26 @@
+# Parse Kconfig .config file as an attrset
+
+{ lib }:
+
+configfile:
+
+let
+  configRegex = "(CONFIG_[^.]+)=(([^\"]*)|(\".*\"))";
+  process = line:
+    let
+      matches = lib.strings.match configRegex line;
+      name = lib.elemAt matches 0;
+      valSimple = lib.elemAt matches 2;
+      valQuoted = lib.elemAt matches 3;
+      value =
+        if valSimple == null
+        then lib.strings.fromJSON valQuoted
+        else valSimple;
+    in
+      if matches == null
+      then [ ]
+      else [ { inherit name value; } ];
+
+  lines = lib.strings.splitString "\n" (lib.readFile configfile);
+in
+  lib.listToAttrs (lib.lists.concatMap process lines)
