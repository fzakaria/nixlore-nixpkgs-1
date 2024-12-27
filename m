From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] caddy: refactor and better error output for withPlugin passthru
Date: Fri, 27 Dec 2024 22:10:37 +0000
Message-ID: <368657.patch.24e4a8e10380@nixpkgs.nixlore.dev>
In-Reply-To: <368657@nixpkgs.nixlore.dev>
References: <368657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368657/commits/24e4a8e1038059e894634fe093c8876428579516
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/plugins.nix | 71 ++++++++++++++++++++++++++-----
 1 file changed, 60 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
index 790c1180be67..e46a98167eae 100644
--- a/pkgs/by-name/ca/caddy/plugins.nix
+++ b/pkgs/by-name/ca/caddy/plugins.nix
@@ -1,3 +1,4 @@
+# callPackage args
 {
   lib,
   stdenv,
@@ -7,19 +8,44 @@
   git,
   caddy,
 }:
+
+let
+  inherit (builtins) hashString;
+  inherit (lib)
+    assertMsg
+    concatMapStrings
+    elemAt
+    fakeHash
+    filter
+    hasInfix
+    length
+    lessThan
+    sort
+    toShellVar
+    ;
+in
+
+# pkgs.caddy.withPlugins args
 {
   plugins,
-  hash ? lib.fakeHash,
+  hash ? fakeHash,
 }:
+
 let
-  pluginsSorted = lib.sort lib.lessThan plugins;
-  pluginsList = lib.concatMapStrings (plugin: "${plugin}-") pluginsSorted;
-  pluginsHash = builtins.hashString "md5" pluginsList;
-  pluginsWithoutVersion = lib.filter (p: !lib.hasInfix "@" p) pluginsSorted;
+  pluginsSorted = sort lessThan plugins;
+  pluginsList = concatMapStrings (plugin: "${plugin}-") pluginsSorted;
+  pluginsHash = hashString "md5" pluginsList;
+  pluginsWithoutVersion = filter (p: !hasInfix "@" p) pluginsSorted;
 in
-assert lib.assertMsg (
-  lib.length pluginsWithoutVersion == 0
-) "All plugins should have a version (eg ${lib.elemAt pluginsWithoutVersion 0}@x.y.z)!";
+
+# eval barrier: user provided plugins must have tags
+# the go module must either be tagged in upstream repo
+# or user must provide commit sha or a pseudo-version number
+# https://go.dev/doc/modules/version-numbers#pseudo-version-number
+assert assertMsg (
+  length pluginsWithoutVersion == 0
+) "Plugins must have tags present (e.g. ${elemAt pluginsWithoutVersion 0}@x.y.z)!";
+
 caddy.overrideAttrs (
   finalAttrs: prevAttrs: {
     vendorHash = null;
@@ -38,7 +64,7 @@ caddy.overrideAttrs (
       dontUnpack = true;
       buildPhase =
         let
-          withArgs = lib.concatMapStrings (plugin: "--with ${plugin} ") pluginsSorted;
+          withArgs = concatMapStrings (plugin: "--with ${plugin} ") pluginsSorted;
         in
         ''
           export GOCACHE=$TMPDIR/go-cache
@@ -55,11 +81,14 @@ caddy.overrideAttrs (
       outputHashAlgo = "sha256";
     };
 
+    # xcaddy built output always uses pseudo-version number
+    # we enforce user provided plugins are present and have matching tags here
     doInstallCheck = true;
     installCheckPhase = ''
       runHook preInstallCheck
 
-      ${lib.toShellVar "notfound" pluginsSorted}
+      ${toShellVar "notfound" pluginsSorted}
+
       while read kind module version; do
         [[ "$kind" = "dep" ]] || continue
         module="''${module}@''${version}"
@@ -69,8 +98,28 @@ caddy.overrideAttrs (
           fi
         done
       done < <($out/bin/caddy build-info)
+
       if (( ''${#notfound[@]} )); then
-        >&2 echo "Plugins not found: ''${notfound[@]}"
+        for plugin in "''${notfound[@]}"; do
+          base=''${plugin%@*}
+          specified=''${plugin#*@}
+          found=0
+
+          while read kind module expected; do
+            [[ "$kind" = "dep" && "$module" = "$base" ]] || continue
+            echo "Plugin \"$base\" have incorrect tag:"
+            echo "  specified: \"$base@$specified\""
+            echo "  got: \"$base@$expected\""
+            found=1
+          done < <($out/bin/caddy build-info)
+
+          if (( found == 0 )); then
+            echo "Plugin \"$base\" not found in build:"
+            echo "  specified: \"$base@$specified\""
+            echo "  plugin does not exist in the xcaddy build output, open an issue in nixpkgs or upstream"
+          fi
+        done
+
         exit 1
       fi
 
