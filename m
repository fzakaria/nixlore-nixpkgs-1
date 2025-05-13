From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] signal-desktop: make the ringrtc filename platform-agnostic
Date: Tue, 13 May 2025 22:47:10 +0000
Message-ID: <406886.patch.ab5b6d65f91c@nixpkgs.nixlore.dev>
In-Reply-To: <406886@nixpkgs.nixlore.dev>
References: <406886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406886/commits/ab5b6d65f91cb57acd43a2e5b9984c9561642ed7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/si/signal-desktop/package.nix | 32 ++++++++--------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 84e31366592f..c277aaf25a20 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -21,23 +21,6 @@ let
   pnpm = pnpm_10.override { inherit nodejs; };
   electron = electron_35;
 
-  nodeOS =
-    {
-      "linux" = "linux";
-      "darwin" = "darwin";
-    }
-    .${stdenv.hostPlatform.parsed.kernel.name}
-      or (throw "unsupported platform ${stdenv.hostPlatform.parsed.kernel.name}");
-
-  nodeArch =
-    {
-      # https://nodejs.org/api/os.html#osarch
-      "x86_64" = "x64";
-      "aarch64" = "arm64";
-    }
-    .${stdenv.hostPlatform.parsed.cpu.name}
-      or (throw "unsupported platform ${stdenv.hostPlatform.parsed.cpu.name}");
-
   libsignal-node = callPackage ./libsignal-node.nix { inherit nodejs; };
   signal-sqlcipher = callPackage ./signal-sqlcipher.nix { inherit pnpm nodejs; };
 
@@ -170,14 +153,21 @@ stdenv.mkDerivation (finalAttrs: {
       die "ringrtc version mismatch"
     fi
 
-    mkdir -p node_modules/@signalapp/ringrtc/build
     install -D ${ringrtc}/lib/libringrtc${stdenv.hostPlatform.extensions.library} \
-      node_modules/@signalapp/ringrtc/build/${nodeOS}/libringrtc-${nodeArch}.node
+      node_modules/@signalapp/ringrtc/build/libringrtc.node
+
+    substituteInPlace package.json \
+      --replace-fail '"node_modules/@signalapp/ringrtc/build/''${platform}/*''${arch}*.node",' \
+                     '"node_modules/@signalapp/ringrtc/build/libringrtc.node",'
+
+    substituteInPlace node_modules/@signalapp/ringrtc/dist/ringrtc/Native.js \
+      --replace-fail 'exports.default = require(`../../build/''${os.platform()}/libringrtc-''${process.arch}.node`);' \
+                     'exports.default = require(`../../build/libringrtc.node`);'
 
-    rm -fr node_modules/@signalapp/libsignal-client/prebuilds
+    rm -r node_modules/@signalapp/libsignal-client/prebuilds
     cp -r ${libsignal-node}/lib node_modules/@signalapp/libsignal-client/prebuilds
 
-    rm -fr node_modules/@signalapp/sqlcipher
+    rm -r node_modules/@signalapp/sqlcipher
     cp -r ${signal-sqlcipher} node_modules/@signalapp/sqlcipher
   '';
 
