From: "Egor Savkin" <es@m-labs.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "hedgedoc: move files to share/hedeodc in the package"
Date: Mon, 13 May 2024 08:16:42 +0000
Message-ID: <311289.patch.c9498119e0ff@nixpkgs.nixlore.dev>
In-Reply-To: <311289@nixpkgs.nixlore.dev>
References: <311289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311289/commits/c9498119e0fff5fad99e5395e9b061e66bb43e37
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e91a7b7a4e9513f4a2741b1a38c52fb81d4c9415.
---
 nixos/modules/services/web-apps/hedgedoc.nix |  6 +++---
 pkgs/servers/web-apps/hedgedoc/default.nix   | 11 +++++------
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index 919d870b3a2c..b25d68155fd4 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -236,9 +236,9 @@ in
     };
 
     services.hedgedoc.settings = {
-      defaultNotePath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/default.md";
-      docsPath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/docs";
-      viewPath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/views";
+      defaultNotePath = lib.mkDefault "${cfg.package}/public/default.md";
+      docsPath = lib.mkDefault "${cfg.package}/public/docs";
+      viewPath = lib.mkDefault "${cfg.package}/public/views";
     };
 
     systemd.services.hedgedoc = {
diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
index 1992c14270e7..c347aacea46a 100644
--- a/pkgs/servers/web-apps/hedgedoc/default.nix
+++ b/pkgs/servers/web-apps/hedgedoc/default.nix
@@ -84,19 +84,18 @@ in stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/hedgedoc
-    cp -r bin $out
-    cp -r {app.js,lib,locales,node_modules,package.json,public} $out/share/hedgedoc
+    mkdir -p $out
+    cp -R {app.js,bin,lib,locales,node_modules,package.json,public} $out
 
     for bin in $out/bin/*; do
       wrapProgram $bin \
         --set NODE_ENV production \
-        --set NODE_PATH "$out/share/hedgedoc/lib/node_modules"
+        --set NODE_PATH "$out/lib/node_modules"
     done
     makeWrapper ${nodejs}/bin/node $out/bin/hedgedoc \
-      --add-flags $out/share/hedgedoc/app.js \
+      --add-flags $out/app.js \
       --set NODE_ENV production \
-      --set NODE_PATH "$out/share/hedgedoc/lib/node_modules"
+      --set NODE_PATH "$out/lib/node_modules"
 
     runHook postInstall
   '';
