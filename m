From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nodejs: do not copy lib headers
Date: Wed, 14 Aug 2024 16:40:58 +0000
Message-ID: <334662.patch.c6394ef6a780@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662/commits/c6394ef6a780358c1853deca00d6522c8af932db
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we should be using propagatedBuildInputs if we really need
these headers for dependent packages, but it looks like we actually
don’t need them at all.
---
 pkgs/development/web/nodejs/default.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 7422706c0443..227075f81609 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -28,17 +28,6 @@
 }:
 
 let
-  # FIXME: add dev output and use propagatedBuildInputs instead of copying
-  # headers. Delaying this change since it is a significant refactor. Also
-  # Nixpkgs currently uses Node.js package as a provider for libv8 (because
-  # actual v8 package is outdated). We should instead update the v8 package
-  # and remove libv8 output from Node.js…
-  copyLibHeaders = map (p: "${lib.getDev p}/include/*") [
-    openssl
-    zlib
-    libuv
-  ];
-
   inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
 
   # Currently stdenv sets CC/LD/AR/etc environment variables to program names
@@ -365,10 +354,6 @@ let
           done
         ''
         + ''
-          # install the missing headers for node-gyp
-          # FIXME: add dev output and use propagatedBuildInputs instead of copying headers.
-          cp -r ${lib.concatStringsSep " " copyLibHeaders} $out/include/node
-
           # assemble a static v8 library and put it in the 'libv8' output
           mkdir -p $libv8/lib
           pushd out/Release/obj
