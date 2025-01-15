From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chromium: unbreak building M132 by using Rust 1.83 instead of 1.82
Date: Wed, 15 Jan 2025 16:45:54 +0000
Message-ID: <374107.patch.3234d6be7727@nixpkgs.nixlore.dev>
In-Reply-To: <374107@nixpkgs.nixlore.dev>
References: <374107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374107/commits/3234d6be7727dfae6e769a33db02264e65544b30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/default.nix  | 78 +++++++++++--------
 1 file changed, 46 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 0d27ac56330d..520583337fe0 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -39,7 +39,11 @@
 }:
 
 let
-  stdenv = pkgs.rustc.llvmPackages.stdenv;
+  stdenv =
+    if lib.versionAtLeast upstream-info.version "132" then
+      pkgs.rustPackages_1_83.rustc.llvmPackages.stdenv
+    else
+      pkgs.rustc.llvmPackages.stdenv;
 
   # Helper functions for changes that depend on specific versions:
   warnObsoleteVersionConditional =
@@ -69,37 +73,47 @@ let
   chromium = rec {
     inherit stdenv upstream-info;
 
-    mkChromiumDerivation = callPackage ./common.nix ({
-      inherit chromiumVersionAtLeast versionRange;
-      inherit
-        proprietaryCodecs
-        cupsSupport
-        pulseSupport
-        ungoogled
-        ;
-      gnChromium = buildPackages.gn.overrideAttrs (
-        oldAttrs:
-        {
-          version = if (upstream-info.deps.gn ? "version") then upstream-info.deps.gn.version else "0";
-          src = fetchgit {
-            url = "https://gn.googlesource.com/gn";
-            inherit (upstream-info.deps.gn) rev hash;
-          };
-        }
-        // lib.optionalAttrs (chromiumVersionAtLeast "127") {
-          # Relax hardening as otherwise gn unstable 2024-06-06 and later fail with:
-          # cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
-          hardeningDisable = [ "format" ];
-        }
-        // lib.optionalAttrs (chromiumVersionAtLeast "130") {
-          # At the time of writing, gn is at v2024-05-13 and has a backported patch.
-          # This patch appears to be already present in v2024-09-09 (from M130), which
-          # results in the patch not applying and thus failing the build.
-          # As a work around until gn is updated again, we filter specifically that patch out.
-          patches = lib.filter (e: lib.getName e != "LFS64.patch") oldAttrs.patches;
-        }
-      );
-    });
+    mkChromiumDerivation = callPackage ./common.nix (
+      {
+        inherit chromiumVersionAtLeast versionRange;
+        inherit
+          proprietaryCodecs
+          cupsSupport
+          pulseSupport
+          ungoogled
+          ;
+        gnChromium = buildPackages.gn.overrideAttrs (
+          oldAttrs:
+          {
+            version = if (upstream-info.deps.gn ? "version") then upstream-info.deps.gn.version else "0";
+            src = fetchgit {
+              url = "https://gn.googlesource.com/gn";
+              inherit (upstream-info.deps.gn) rev hash;
+            };
+          }
+          // lib.optionalAttrs (chromiumVersionAtLeast "127") {
+            # Relax hardening as otherwise gn unstable 2024-06-06 and later fail with:
+            # cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
+            hardeningDisable = [ "format" ];
+          }
+          // lib.optionalAttrs (chromiumVersionAtLeast "130") {
+            # At the time of writing, gn is at v2024-05-13 and has a backported patch.
+            # This patch appears to be already present in v2024-09-09 (from M130), which
+            # results in the patch not applying and thus failing the build.
+            # As a work around until gn is updated again, we filter specifically that patch out.
+            patches = lib.filter (e: lib.getName e != "LFS64.patch") oldAttrs.patches;
+          }
+        );
+      }
+      // lib.optionalAttrs (lib.versionAtLeast upstream-info.version "132") {
+        buildPackages = buildPackages // {
+          rustc = buildPackages.rustPackages_1_83.rustc;
+        };
+        pkgsBuildBuild = pkgsBuildBuild // {
+          rustc = pkgsBuildBuild.rustPackages_1_83.rustc;
+        };
+      }
+    );
 
     browser = callPackage ./browser.nix {
       inherit chromiumVersionAtLeast enableWideVine ungoogled;
