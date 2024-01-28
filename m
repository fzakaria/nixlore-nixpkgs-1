From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana: fix frontend build on aarch64
Date: Sun, 28 Jan 2024 12:37:16 +0000
Message-ID: <284505.patch.905bcfabe10c@nixpkgs.nixlore.dev>
In-Reply-To: <284505@nixpkgs.nixlore.dev>
References: <284505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284505/commits/905bcfabe10c5dfc823f2769c2fb8632adca8927
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it works on x86_64 because it fallback to the prebuilt version and they only added prebuilt ARM binaries in 2.2.0 https://github.com/parcel-bundler/watcher/commit/062bca4887f17a2f448c11a99bfc2f826eb98c3e
- @tgerbet
---
 pkgs/servers/monitoring/grafana/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 3b4d930d4537..53ca53651243 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, buildGoModule, fetchFromGitHub, removeReferencesTo
 , tzdata, wire
-, yarn, nodejs, cacert
+, yarn, nodejs, python3, cacert
 , jq, moreutils
 , nix-update-script, nixosTests
 }:
@@ -74,7 +74,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-Gf2A22d7/8xU/ld7kveqGonVKGFCArGNansPRGhfyXM=";
 
-  nativeBuildInputs = [ wire yarn jq moreutils removeReferencesTo ];
+  nativeBuildInputs = [ wire yarn jq moreutils removeReferencesTo python3 ];
 
   postPatch = ''
     ${patchAwayGrafanaE2E}
@@ -121,6 +121,14 @@ buildGoModule rec {
 
     # Setup node_modules
     export HOME="$(mktemp -d)"
+
+    # Help node-gyp find Node.js headers
+    # (see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#pitfalls-javascript-yarn2nix-pitfalls)
+    mkdir -p $HOME/.node-gyp/${nodejs.version}
+    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
+    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
+    export npm_config_nodedir=${nodejs}
+
     yarn config set enableTelemetry 0
     yarn config set cacheFolder $offlineCache
     yarn --immutable-cache
