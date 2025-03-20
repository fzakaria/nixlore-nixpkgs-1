From: "Psentee" <psentee@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hplip: fix plugin fetch
Date: Thu, 20 Mar 2025 09:57:12 +0000
Message-ID: <391529.patch.05c60b3877b5@nixpkgs.nixlore.dev>
In-Reply-To: <391529@nixpkgs.nixlore.dev>
References: <391529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391529/commits/05c60b3877b5766e803ec452d887f0d91c8d2b20
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HP now returns 403 for unrecognized user-agents, set it to Firefox
prefix (bare 'Mozilla/5.0' wasn't enough).

Also adds `plugin` as a derivation parameter instead of a closed-over
binding so it's possible to `overrideAttrs` it (e.g. point at internal
mirror or vendor the file).
---
 pkgs/by-name/hp/hplip/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 024369818c48..78fe2bb713a9 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -45,6 +45,10 @@ let
   plugin = fetchurl {
     url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
     hash = "sha256-Hzxr3SVmGoouGBU2VdbwbwKMHZwwjWnI7P13Z6LQxao=";
+    curlOptsList = [
+      "--user-agent"
+      "Mozilla/5.0 (X11; Linux x86_64; rv:136.0)"
+    ];
   };
 
   hplipState = replaceVars ./hplip.state {
@@ -238,6 +242,7 @@ python311Packages.buildPythonApplication {
   # Running `hp-diagnose_plugin -g` can be used to diagnose
   # issues with plugins.
   #
+  plugin = if withPlugin then plugin else null;
   postInstall =
     ''
       for resolution in 16x16 32x32 64x64 128x128 256x256; do
@@ -247,7 +252,7 @@ python311Packages.buildPythonApplication {
       done
     ''
     + lib.optionalString withPlugin ''
-      sh ${plugin} --noexec --keep
+      sh $plugin --noexec --keep
       cd plugin_tmp
 
       cp plugin.spec $out/share/hplip/
