From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lightning-terminal: add passthru.updateScript
Date: Sat, 05 Jul 2025 17:41:59 +0000
Message-ID: <422751.patch.7801b951804f@nixpkgs.nixlore.dev>
In-Reply-To: <422751@nixpkgs.nixlore.dev>
References: <422751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422751/commits/7801b951804fc25515bc53fc6b0cc6d748f02d50
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/li/lightning-terminal/package.nix | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index f656f0670ead..a5fdb18c61cd 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -13,6 +13,11 @@
   testers,
   curl,
   lightning-terminal,
+  _experimental-update-script-combinators,
+  gitUpdater,
+  nurl,
+  gitMinimal,
+  writeShellScript,
 }:
 
 buildGoModule rec {
@@ -113,6 +118,48 @@ buildGoModule rec {
     '';
   };
 
+  # Usage: nix-shell maintainers/scripts/update.nix --argstr package lightning-terminal --argstr commit true
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (gitUpdater {
+      rev-prefix = "v";
+      ignoredVersions = ".*rc.*";
+    })
+    {
+      command = [
+        (writeShellScript "update-hashes.sh" ''
+          set -euxo pipefail
+
+          . ${stdenv}/setup
+          PATH="${
+            lib.makeBinPath [
+              gitMinimal
+              nurl
+            ]
+          }:$PATH"
+
+          nixpkgs="$(git rev-parse --show-toplevel)"
+          packageVersion=$(nix --extra-experimental-features nix-command eval --impure --raw -f "$nixpkgs" "$UPDATE_NIX_ATTR_PATH.version")
+          if [ x"$UPDATE_NIX_OLD_VERSION" != x"$packageVersion" ]; then
+            vendorHashOld=${lightning-terminal.vendorHash}
+            vendorHashNew=$(nurl -e "(import $nixpkgs/. { }).$UPDATE_NIX_ATTR_PATH.goModules")
+            yarnOfflineCacheHashOld=${lightning-app.yarnOfflineCache.outputHash}
+            yarnOfflineCacheHashNew=$(nurl -e "let pkgs = (import $nixpkgs/. { }); in \
+              pkgs.fetchYarnDeps \
+                { yarnLock = pkgs.$UPDATE_NIX_ATTR_PATH.src + \"/app/yarn.lock\"; \
+                  hash = pkgs.lib.fakeHash; \
+                }")
+
+            substituteInPlace \
+              "$nixpkgs"/pkgs/by-name/li/lightning-terminal/package.nix \
+              --replace-fail "$vendorHashOld" "$vendorHashNew" \
+              --replace-fail "$yarnOfflineCacheHashOld" "$yarnOfflineCacheHashNew"
+          fi
+        '')
+      ];
+      supportedFeatures = [ "silent" ];
+    }
+  ];
+
   lightning-app = stdenv.mkDerivation {
     pname = "lightning-app";
     src = "${src}/app";
