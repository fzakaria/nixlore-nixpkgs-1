From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] element-web: use yarnConfigHook
Date: Thu, 06 Mar 2025 13:02:18 +0000
Message-ID: <387585.patch.5257372acca0@nixpkgs.nixlore.dev>
In-Reply-To: <387585@nixpkgs.nixlore.dev>
References: <387585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387585/commits/5257372acca0a292bea132906c4c5fe0b1dcc317
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e95ea5544fe494f5ff62bd260d516af15ab5ba05)
---
 .../el/element-web-unwrapped/package.nix      | 25 ++-----------------
 1 file changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
index b03d2a2c79a8..22c01011aa96 100644
--- a/pkgs/by-name/el/element-web-unwrapped/package.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -4,8 +4,7 @@
   fetchFromGitHub,
   fetchYarnDeps,
   jq,
-  yarn,
-  fixup-yarn-lock,
+  yarnConfigHook,
   nodejs,
   jitsi-meet,
 }:
@@ -36,8 +35,7 @@ stdenv.mkDerivation (
     };
 
     nativeBuildInputs = [
-      yarn
-      fixup-yarn-lock
+      yarnConfigHook
       jq
       nodejs
     ];
@@ -53,25 +51,6 @@ stdenv.mkDerivation (
       runHook postBuild
     '';
 
-    configurePhase = ''
-      runHook preConfigure
-
-      export HOME=$PWD/tmp
-      # with the update of openssl3, some key ciphers are not supported anymore
-      # this flag will allow those codecs again as a workaround
-      # see https://medium.com/the-node-js-collection/node-js-17-is-here-8dba1e14e382#5f07
-      # and https://github.com/element-hq/element-web/issues/21043
-      export NODE_OPTIONS=--openssl-legacy-provider
-      mkdir -p $HOME
-
-      fixup-yarn-lock yarn.lock
-      yarn config --offline set yarn-offline-mirror $offlineCache
-      yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
-      patchShebangs node_modules
-
-      runHook postConfigure
-    '';
-
     installPhase = ''
       runHook preInstall
 
