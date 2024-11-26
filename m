From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "libwebsockets: fix build for ca-derivations"
Date: Tue, 26 Nov 2024 15:38:32 +0000
Message-ID: <359318.patch.5d1d70c1f703@nixpkgs.nixlore.dev>
In-Reply-To: <359318@nixpkgs.nixlore.dev>
References: <359318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359318/commits/5d1d70c1f7035c2e1fe475e3b57515c18120a150
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 43fccb0535f447f87a00915e2231fb16c036c352.

After the merge of #359098 this workarround for ca-derivations
isn't needed anymore.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/li/libwebsockets/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libwebsockets/package.nix b/pkgs/by-name/li/libwebsockets/package.nix
index 8cdcd9d19560..af028888b23b 100644
--- a/pkgs/by-name/li/libwebsockets/package.nix
+++ b/pkgs/by-name/li/libwebsockets/package.nix
@@ -5,7 +5,6 @@
 , openssl
 , zlib
 , libuv
-, removeReferencesTo
   # External poll is required for e.g. mosquitto, but discouraged by the maintainer.
 , withExternalPoll ? false
 }:
@@ -25,7 +24,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl zlib libuv ];
 
-  nativeBuildInputs = [ cmake removeReferencesTo ];
+  nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
     "-DLWS_WITH_PLUGINS=ON"
@@ -43,7 +42,6 @@ stdenv.mkDerivation rec {
   );
 
   postInstall = ''
-    find "$out" -type f -exec remove-references-to -t ${stdenv.cc.cc} '{}' +
     # Fix path that will be incorrect on move to "dev" output.
     substituteInPlace "$out/lib/cmake/libwebsockets/LibwebsocketsTargets-release.cmake" \
       --replace "\''${_IMPORT_PREFIX}" "$out"
