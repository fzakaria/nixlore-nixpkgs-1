From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: added support for plugin alias handling
Date: Mon, 16 Jun 2025 13:37:38 +0000
Message-ID: <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
In-Reply-To: <417247@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247/commits/b5b6e0193d93aa09303afb6be9e4ee7b5dfb3dd7
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/plugins.nix | 79 ++++++++++++++++++++++---------
 1 file changed, 57 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
index e46a98167eae..cfe2656a7548 100644
--- a/pkgs/by-name/ca/caddy/plugins.nix
+++ b/pkgs/by-name/ca/caddy/plugins.nix
@@ -29,6 +29,7 @@ in
 {
   plugins,
   hash ? fakeHash,
+  doInstallCheck ? true,
 }:
 
 let
@@ -83,40 +84,74 @@ caddy.overrideAttrs (
 
     # xcaddy built output always uses pseudo-version number
     # we enforce user provided plugins are present and have matching tags here
-    doInstallCheck = true;
+    inherit doInstallCheck;
     installCheckPhase = ''
       runHook preInstallCheck
 
       ${toShellVar "notfound" pluginsSorted}
 
-      while read kind module version; do
-        [[ "$kind" = "dep" ]] || continue
-        module="''${module}@''${version}"
+      local build_info_output
+      build_info_output=$($out/bin/caddy build-info)
+
+      print_common_advice() {
+        echo "  - if you are using \`go.mod\` alias or other advanced usage(s), set \`doInstallCheck = false\` or write your own \`installCheckPhase\` in \`caddy.withPlugins\` call"
+        echo "  - if you are sure this error is caused by packaging, or caused by caddy/xcaddy, raise an issue with nixpkgs or upstream"
+      }
+
+      while read -r kind module version rest; do
+        if [[ "$kind" != "dep" && "$kind" != "=>" ]]; then
+          continue
+        fi
+
+        if [[ -z "$module" || -z "$version" ]]; then
+          continue
+        fi
+
+        local module_from_build="''${module}@''${version}"
+
         for i in "''${!notfound[@]}"; do
-          if [[ ''${notfound[i]} = ''${module} ]]; then
+          local user_plugin="''${notfound[i]}"
+          local expected_in_build="$user_plugin"
+
+          if [[ "$user_plugin" == *"="* ]]; then
+            expected_in_build="''${user_plugin#*=}"
+          fi
+
+          if [[ "$expected_in_build" == "$module_from_build" ]]; then
             unset 'notfound[i]'
+            break
           fi
         done
-      done < <($out/bin/caddy build-info)
+      done < <(echo "$build_info_output")
 
       if (( ''${#notfound[@]} )); then
         for plugin in "''${notfound[@]}"; do
-          base=''${plugin%@*}
-          specified=''${plugin#*@}
-          found=0
-
-          while read kind module expected; do
-            [[ "$kind" = "dep" && "$module" = "$base" ]] || continue
-            echo "Plugin \"$base\" have incorrect tag:"
-            echo "  specified: \"$base@$specified\""
-            echo "  got: \"$base@$expected\""
-            found=1
-          done < <($out/bin/caddy build-info)
-
-          if (( found == 0 )); then
-            echo "Plugin \"$base\" not found in build:"
-            echo "  specified: \"$base@$specified\""
-            echo "  plugin does not exist in the xcaddy build output, open an issue in nixpkgs or upstream"
+          if [[ "$plugin" == *"="* ]]; then
+            echo "Plugin with alias \"$plugin\" not found in build:"
+            echo "  The check looks for the replacement module \"''${plugin#*=}\" in the build output."
+            echo "  This replacement module was not found:"
+            print_common_advice
+          else
+            local base=''${plugin%@*}
+            local specified=''${plugin#*@}
+            local found=0
+
+            while read -r kind module expected rest; do
+              if [[ ("$kind" = "dep" || "$kind" = "=>") && "$module" = "$base" ]]; then
+                echo "Plugin \"$base\" have incorrect tag:"
+                echo "  specified: \"$base@$specified\""
+                echo "  got: \"$base@$expected\""
+                found=1
+                break
+              fi
+            done < <(echo "$build_info_output")
+
+            if (( found == 0 )); then
+              echo "Plugin \"$base\" not found in build:"
+              echo "  specified: \"$base@$specified\""
+              echo "  plugin does not exist in the xcaddy build output:"
+              print_common_advice
+            fi
           fi
         done
 
