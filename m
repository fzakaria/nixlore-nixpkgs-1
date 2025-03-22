From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] alsa-ucm-conf: replace executable paths more flexibly
Date: Sat, 22 Mar 2025 10:24:45 +0000
Message-ID: <392058.patch.8d053ec59892@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058/commits/8d053ec5989296856496a96574c8c03f61b6b3d5
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of replacing executable paths in specific files, search for exec
directives in all configuration files, replacing executables with their
corresponding absolute store paths according to an attribute set,
falling back to ‘false’ for packages unavailable on the host platform.
---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 63 ++++++++++++++++++-----
 1 file changed, 49 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index d414b65db9f0..8d0098372175 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -4,11 +4,13 @@
   lib,
   stdenvNoCC,
   coreutils,
-  kmod,
+  kmod ? null,
   alsa-lib,
-}:
+}@attrs:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "alsa-ucm-conf";
   version = "1.2.15.3-unstable-2026-01-29";
 
@@ -22,21 +24,54 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontBuild = true;
   doInstallCheck = true;
 
+  executablePkgs = {
+    # circular dependency
+    # alsa-utils = [ "nhlt-dmic-info" ];
+
+    coreutils = [
+      "mkdir"
+      "rm"
+    ];
+
+    kmod = [ "modprobe" ];
+  };
+
+  postPatch = ''
+    # substitute executable paths in exec directives with absolute store paths
+    find . -type f -name \*.conf -print0 | xargs -0 -r -- sed -E -i \
+    ${
+      lib.concatStringsSep " \\\n" (
+        lib.mapAttrsToList (
+          name: exes:
+          let
+            pkg = attrs.${name};
+          in
+          "  -e "
+          +
+            lib.escapeShellArg
+              # matches exec directives with opening quote and executable names,
+              # optionally prefixed with ‘-’ and ‘/bin/’ or ‘/sbin/’, capturing
+              # the directive with opening quote and optional ‘-’ (\1), the path
+              # prefix (\2) and the executable name (\3)
+              ''s:(\<exec\>\s+"-?)(/s?bin/)?\<(${lib.concatStringsSep "|" exes})\>:\1${
+                if pkg != null && lib.meta.availableOn stdenvNoCC.hostPlatform pkg then
+                  lib.getBin pkg + "/bin/\\3"
+                else
+                  # fall back to ‘false’ for unavailable packages
+                  lib.getExe' coreutils "false"
+              }:''
+
+        ) finalAttrs.executablePkgs
+      )
+    } \
+      --
+  '';
+
   installPhase = ''
     runHook preInstall
 
-    substituteInPlace ucm2/lib/card-init.conf \
-      --replace-fail "/bin/rm" "${coreutils}/bin/rm" \
-      --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
-  ''
-  + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
-    substituteInPlace ucm2/common/ctl/led.conf \
-      --replace-fail '/sbin/modprobe' '${kmod}/bin/modprobe'
-  ''
-  + ''
-
-    mkdir -p $out/share/alsa
-    cp -r ucm ucm2 $out/share/alsa
+    mkdir -p "$out/share/alsa"
+    cp -r ucm ucm2 "$out/share/alsa"
 
     runHook postInstall
   '';
