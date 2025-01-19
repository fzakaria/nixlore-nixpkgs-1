From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zap-chip: fix apack.json
Date: Sun, 19 Jan 2025 14:19:15 +0000
Message-ID: <375071.patch.b21bb7f0457b@nixpkgs.nixlore.dev>
In-Reply-To: <375071@nixpkgs.nixlore.dev>
References: <375071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375071/commits/b21bb7f0457bb78a5130d1ce7efa8f729ffca895
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also notice that the electron package was already installed in node
modules

since the apack reference both the gui and cli, leave the cli installed
in gui mode

Related: https://github.com/NixOS/nixpkgs/issues/374582#issuecomment-2600812789
---
 pkgs/by-name/za/zap-chip/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
index 8ccd3badb9df..fd59a002b428 100644
--- a/pkgs/by-name/za/zap-chip/package.nix
+++ b/pkgs/by-name/za/zap-chip/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   electron_31,
   fetchFromGitHub,
+  jq,
   writers,
   makeWrapper,
   withGui ? false,
@@ -50,6 +51,9 @@ buildNpmPackage rec {
     ''
       cp ${writers.writeJSON "zapversion.json" versionJson} .version.json
       cat .version.json
+      # this file is required to use zap-cli with scl
+      < apack.json jq '.path = [ "'"$out"'/bin" ]' > apack.json.new
+      mv -f apack.json.new apack.json
     '';
 
   postBuild = lib.optionalString withGui ''
@@ -59,26 +63,22 @@ buildNpmPackage rec {
       -c.electronVersion=${electron.version}
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    jq
+  ];
 
   postInstall =
     ''
       # this file is also used at runtime
       install -m644 .version.json $out/lib/node_modules/zap/
-    ''
-    + lib.optionalString (!withGui) ''
+
       # home-assistant chip-* python packages need the executable under the name zap-cli
       mv $out/bin/zap $out/bin/zap-cli
     ''
     + lib.optionalString withGui ''
-      pushd dist/linux-*unpacked
-      mkdir -p $out/opt/zap-chip
-      cp -r locales resources{,.pak} $out/opt/zap-chip
-      popd
-
-      rm $out/bin/zap
       makeWrapper '${lib.getExe electron}' "$out/bin/zap" \
-        --add-flags $out/opt/zap-chip/resources/app.asar \
+        --add-flags $out/lib/node_modules/zap/dist/linux-unpacked/resources/app.asar \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
         --set-default ELECTRON_IS_DEV 0 \
         --inherit-argv0
