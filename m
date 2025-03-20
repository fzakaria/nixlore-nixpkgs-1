From: "Psentee" <psentee@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hplip: add plugin to `srcs` as optional
Date: Thu, 20 Mar 2025 09:57:14 +0000
Message-ID: <391529.patch.807067d65d3c@nixpkgs.nixlore.dev>
In-Reply-To: <391529@nixpkgs.nixlore.dev>
References: <391529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391529/commits/807067d65d3c02dd8b9f69e4f6f1810a01624294
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hplip/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 73bfefc09a8e..619478ad6b00 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -79,9 +79,20 @@ assert
     || throw "HPLIP plugin not supported on ${stdenv.hostPlatform.system}";
 
 python311Packages.buildPythonApplication {
-  inherit pname version src;
+  inherit pname version;
   format = "other";
 
+  srcs = [ src ] ++ lib.optional withPlugin plugin;
+
+  unpackCmd = lib.optionalString withPlugin ''
+    if ! [[ "$curSrc" =~ -plugin\.run$ ]]; then return 1; fi # fallback to regular unpackCmdHooks
+
+    # Unpack plugin shar
+    sh "$curSrc" --noexec --keep
+  '';
+
+  sourceRoot = "${pname}-${version}";
+
   buildInputs =
     [
       libjpeg
@@ -238,7 +249,6 @@ python311Packages.buildPythonApplication {
   # Running `hp-diagnose_plugin -g` can be used to diagnose
   # issues with plugins.
   #
-  plugin = if withPlugin then plugin else null;
   postInstall =
     ''
       for resolution in 16x16 32x32 64x64 128x128 256x256; do
@@ -248,8 +258,7 @@ python311Packages.buildPythonApplication {
       done
     ''
     + lib.optionalString withPlugin ''
-      sh $plugin --noexec --keep
-      cd plugin_tmp
+      pushd $NIX_BUILD_TOP/plugin_tmp
 
       cp plugin.spec $out/share/hplip/
 
@@ -285,6 +294,8 @@ python311Packages.buildPythonApplication {
 
       mkdir -p $out/var/lib/hp
       cp ${hplipState} $out/var/lib/hp/hplip.state
+
+      popd
     '';
 
   # The installed executables are just symlinks into $out/share/hplip,
