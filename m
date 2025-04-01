From: "psentee" <135014396+psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip: fix plugin fetch (#391529)
Date: Tue, 01 Apr 2025 00:16:50 +0000
Message-ID: <395044.patch.f8711b65fac3@nixpkgs.nixlore.dev>
In-Reply-To: <395044@nixpkgs.nixlore.dev>
References: <395044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395044/commits/f8711b65fac3bead0f9934d9b91f49815d6da2fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60b7c9f8ca680b58b2f3db2a95dcea5da0869286)
---
 pkgs/by-name/hp/hplip/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index d5d7e1cc99b3..d9315e8f6399 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -43,7 +43,7 @@ let
   };
 
   plugin = fetchurl {
-    url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
+    url = "https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/${pname}-${version}-plugin.run";
     hash = "sha256-Hzxr3SVmGoouGBU2VdbwbwKMHZwwjWnI7P13Z6LQxao=";
   };
 
@@ -80,9 +80,20 @@ assert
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
@@ -238,8 +249,7 @@ python311Packages.buildPythonApplication {
       done
     ''
     + lib.optionalString withPlugin ''
-      sh ${plugin} --noexec --keep
-      cd plugin_tmp
+      pushd $NIX_BUILD_TOP/plugin_tmp
 
       cp plugin.spec $out/share/hplip/
 
@@ -275,6 +285,8 @@ python311Packages.buildPythonApplication {
 
       mkdir -p $out/var/lib/hp
       cp ${hplipState} $out/var/lib/hp/hplip.state
+
+      popd
     '';
 
   # The installed executables are just symlinks into $out/share/hplip,
