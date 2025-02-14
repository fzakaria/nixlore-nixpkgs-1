From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Format
Date: Fri, 14 Feb 2025 00:34:19 +0000
Message-ID: <381909.patch.2da58580b923@nixpkgs.nixlore.dev>
In-Reply-To: <381909@nixpkgs.nixlore.dev>
References: <381909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381909/commits/2da58580b923a1d7578a354ab39f618f8b7a4feb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34f269c14ac18d89ddee9a8f54b1ca92a85bbcc6)
---
 .../nix/2_26/packaging/everything.nix         | 88 ++++++++++---------
 1 file changed, 45 insertions(+), 43 deletions(-)

diff --git a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
index c89d35a60a7d..7ac7a156d226 100644
--- a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
@@ -68,50 +68,52 @@ let
           ;
       };
 
-  dev = nixAttrs: stdenv.mkDerivation (finalAttrs: {
-    name = "nix-${nix-cli.version}-dev";
-    pname = "nix";
-    version = nix-cli.version;
-    dontUnpack = true;
-    dontBuild = true;
-    libs = map lib.getDev (lib.attrValues libs);
-    installPhase = ''
-      mkdir -p $out/nix-support
-      echo $libs >> $out/nix-support/propagated-build-inputs
-      echo ${nixAttrs.finalPackage} >> $out/nix-support/propagated-build-inputs
-    '';
-    passthru = {
-      tests = {
-        # TODO: is this supposed to work for a dev output?
-        # pkg-config = testers.hasPkgConfigModules {
-        #   package = finalAttrs.finalPackage;
-        # };
-      };
+  dev =
+    nixAttrs:
+    stdenv.mkDerivation (finalAttrs: {
+      name = "nix-${nix-cli.version}-dev";
+      pname = "nix";
+      version = nix-cli.version;
+      dontUnpack = true;
+      dontBuild = true;
+      libs = map lib.getDev (lib.attrValues libs);
+      installPhase = ''
+        mkdir -p $out/nix-support
+        echo $libs >> $out/nix-support/propagated-build-inputs
+        echo ${nixAttrs.finalPackage} >> $out/nix-support/propagated-build-inputs
+      '';
+      passthru = {
+        tests = {
+          # TODO: is this supposed to work for a dev output?
+          # pkg-config = testers.hasPkgConfigModules {
+          #   package = finalAttrs.finalPackage;
+          # };
+        };
+
+        # If we were to fully emulate output selection here, we'd confuse the Nix CLIs,
+        # because they rely on `drvPath`.
+        dev = finalAttrs.finalPackage.out;
+        out = nixAttrs.finalPackage.out;
 
-      # If we were to fully emulate output selection here, we'd confuse the Nix CLIs,
-      # because they rely on `drvPath`.
-      dev = finalAttrs.finalPackage.out;
-      out = nixAttrs.finalPackage.out;
-
-      libs = throw "`nix.dev.libs` is not meant to be used; use `nix.libs` instead.";
-    };
-    meta = {
-      pkgConfigModules = [
-        "nix-cmd"
-        "nix-expr"
-        "nix-expr-c"
-        "nix-fetchers"
-        "nix-flake"
-        "nix-flake-c"
-        "nix-main"
-        "nix-main-c"
-        "nix-store"
-        "nix-store-c"
-        "nix-util"
-        "nix-util-c"
-      ];
-    };
-  });
+        libs = throw "`nix.dev.libs` is not meant to be used; use `nix.libs` instead.";
+      };
+      meta = {
+        pkgConfigModules = [
+          "nix-cmd"
+          "nix-expr"
+          "nix-expr-c"
+          "nix-fetchers"
+          "nix-flake"
+          "nix-flake-c"
+          "nix-main"
+          "nix-main-c"
+          "nix-store"
+          "nix-store-c"
+          "nix-util"
+          "nix-util-c"
+        ];
+      };
+    });
   devdoc = buildEnv {
     name = "nix-${nix-cli.version}-devdoc";
     paths = [
