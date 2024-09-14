From: "div72" <div72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 14 Sep 2024 14:49:12 +0000
Message-ID: <274052.rc1759747352@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1708463818@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1708463818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1759747352
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix

diff
```diff
diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
index fb2faad56350..81a8ee568fbd 100644
--- a/pkgs/by-name/dr/draupnir/package.nix
+++ b/pkgs/by-name/dr/draupnir/package.nix
@@ -3,7 +3,10 @@
 , makeWrapper
 , nodejs
 , matrix-sdk-crypto-nodejs
+, python3
 , sqlite
+, srcOnly
+, removeReferencesTo
 , mkYarnPackage
 , fetchYarnDeps
 , nixosTests
@@ -12,6 +15,7 @@
 # docs: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#yarn2nix-javascript-yarn2nix
 let
   hashesFile = builtins.fromJSON (builtins.readFile ./hashes.json);
+  nodeSources = srcOnly nodejs;
 in
   mkYarnPackage rec {
     pname = "draupnir";
@@ -37,11 +41,30 @@ in
     yarnLock = src + "/yarn.lock";
     packageJSON = ./package.json;
 
+    pkgConfig = {
+      "@matrix-org/matrix-sdk-crypto-nodejs" = {
+        postInstall = ''
+          # replace with the built package
+          cd ..
+          rm -r matrix-sdk-crypto-nodejs
+          ln -s ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/* ./
+        '';
+      };
+
+      better-sqlite3 = {
+        nativeBuildInputs = [ python3 ];
+        postInstall = ''
+          # build native sqlite bindings
+          npm run build-release --offline --nodedir="${nodeSources}"
+          find build -type f -exec \
+            ${removeReferencesTo}/bin/remove-references-to \
+            -t "${nodeSources}" {} \;
+       '';
+      };
+    };
+
     #prebuild phase
     preBuild = ''
-      # copy built modules to package...
-      echo "Copying built matrix-sdk-crypto-nodejs modules to package..."
-      cp -a ${matrix-sdk-crypto-nodejs}/lib/node_modules/* node_modules/
       echo "Adding version.txt..."
       mkdir -p deps/draupnir/
       echo "${version}-nix" > deps/draupnir/version.txt
```
[matrix-appservice-discord](https://github.com/NixOS/nixpkgs/blob/99f0ff6304ad7ce83c2ecfcb1210e0dafc045d68/pkgs/servers/matrix-appservice-discord/default.nix#L34) also seems to bundle it in.
