From: "Vincent Bernat" <vincent@bernat.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] caddy: move withPlugins function into a dedicated file
Date: Sat, 23 Nov 2024 23:26:06 +0000
Message-ID: <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
In-Reply-To: <358586@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586/commits/4642e27d9ac80bc61f81cadb23087b6141de2323
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix | 71 +--------------------------
 pkgs/by-name/ca/caddy/plugins.nix | 80 +++++++++++++++++++++++++++++++
 2 files changed, 82 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/ca/caddy/plugins.nix

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index bf4865a53e08..5a07a76181cf 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -1,5 +1,6 @@
 { lib
 , buildGoModule
+, callPackage
 , fetchFromGitHub
 , nixosTests
 , caddy
@@ -74,75 +75,7 @@ buildGoModule {
         package = caddy;
       };
     };
-    withPlugins =
-      { plugins
-      , hash ? lib.fakeHash
-      }: caddy.overrideAttrs (finalAttrs: prevAttrs:
-      let
-        pluginsSorted = builtins.sort builtins.lessThan plugins;
-        pluginsList = lib.concatMapStrings (plugin: "${plugin}-") pluginsSorted;
-        pluginsHash = builtins.hashString "md5" pluginsList;
-        pluginsWithoutVersion = builtins.filter (p: !lib.hasInfix "@" p) pluginsSorted;
-      in
-      assert lib.assertMsg (builtins.length pluginsWithoutVersion == 0)
-        "All plugins should have a version (eg ${builtins.elemAt pluginsWithoutVersion 0}@x.y.z)!";
-      {
-        vendorHash = null;
-        subPackages = [ "." ];
-
-        src = stdenv.mkDerivation {
-          pname = "caddy-src-with-plugins-${pluginsHash}";
-          version = finalAttrs.version;
-
-          nativeBuildInputs = [
-            go
-            xcaddy
-            cacert
-            git
-          ];
-          dontUnpack = true;
-          buildPhase =
-            let
-              withArgs = lib.concatMapStrings (plugin: "--with ${plugin} ") pluginsSorted;
-            in
-            ''
-              export GOCACHE=$TMPDIR/go-cache
-              export GOPATH="$TMPDIR/go"
-              XCADDY_SKIP_BUILD=1 TMPDIR="$PWD" xcaddy build v${finalAttrs.version} ${withArgs}
-              (cd buildenv* && go mod vendor)
-            '';
-          installPhase = ''
-            mv buildenv* $out
-          '';
-
-          outputHashMode = "recursive";
-          outputHash = hash;
-          outputHashAlgo = "sha256";
-        };
-
-
-        doInstallCheck = true;
-        installCheckPhase = ''
-          runHook preInstallCheck
-
-          ${lib.toShellVar "notfound" pluginsSorted}
-          while read kind module version; do
-            [[ "$kind" = "dep" ]] || continue
-            module="''${module}@''${version}"
-            for i in "''${!notfound[@]}"; do
-              if [[ ''${notfound[i]} = ''${module} ]]; then
-                unset 'notfound[i]'
-              fi
-            done
-          done < <($out/bin/caddy build-info)
-          if (( ''${#notfound[@]} )); then
-            >&2 echo "Plugins not found: ''${notfound[@]}"
-            exit 1
-          fi
-
-          runHook postInstallCheck
-        '';
-      });
+    withPlugins = callPackage ./plugins.nix { inherit caddy; };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
new file mode 100644
index 000000000000..be2e2230be85
--- /dev/null
+++ b/pkgs/by-name/ca/caddy/plugins.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  go,
+  xcaddy,
+  cacert,
+  git,
+  caddy,
+}:
+{
+  plugins,
+  hash ? lib.fakeHash,
+}:
+let
+  pluginsSorted = builtins.sort builtins.lessThan plugins;
+  pluginsList = lib.concatMapStrings (plugin: "${plugin}-") pluginsSorted;
+  pluginsHash = builtins.hashString "md5" pluginsList;
+  pluginsWithoutVersion = builtins.filter (p: !lib.hasInfix "@" p) pluginsSorted;
+in
+assert lib.assertMsg (
+  builtins.length pluginsWithoutVersion == 0
+) "All plugins should have a version (eg ${builtins.elemAt pluginsWithoutVersion 0}@x.y.z)!";
+caddy.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    vendorHash = null;
+    subPackages = [ "." ];
+
+    src = stdenv.mkDerivation {
+      pname = "caddy-src-with-plugins-${pluginsHash}";
+      version = finalAttrs.version;
+
+      nativeBuildInputs = [
+        go
+        xcaddy
+        cacert
+        git
+      ];
+      dontUnpack = true;
+      buildPhase =
+        let
+          withArgs = lib.concatMapStrings (plugin: "--with ${plugin} ") pluginsSorted;
+        in
+        ''
+          export GOCACHE=$TMPDIR/go-cache
+          export GOPATH="$TMPDIR/go"
+          XCADDY_SKIP_BUILD=1 TMPDIR="$PWD" xcaddy build v${finalAttrs.version} ${withArgs}
+          (cd buildenv* && go mod vendor)
+        '';
+      installPhase = ''
+        mv buildenv* $out
+      '';
+
+      outputHashMode = "recursive";
+      outputHash = hash;
+      outputHashAlgo = "sha256";
+    };
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      ${lib.toShellVar "notfound" pluginsSorted}
+      while read kind module version; do
+        [[ "$kind" = "dep" ]] || continue
+        module="''${module}@''${version}"
+        for i in "''${!notfound[@]}"; do
+          if [[ ''${notfound[i]} = ''${module} ]]; then
+            unset 'notfound[i]'
+          fi
+        done
+      done < <($out/bin/caddy build-info)
+      if (( ''${#notfound[@]} )); then
+        >&2 echo "Plugins not found: ''${notfound[@]}"
+        exit 1
+      fi
+
+      runHook postInstallCheck
+    '';
+  }
+)
