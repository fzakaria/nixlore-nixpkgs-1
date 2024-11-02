From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 16:02:22 +0000
Message-ID: <353157.patch.bc19d6ebef18@nixpkgs.nixlore.dev>
In-Reply-To: <353157@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157/commits/bc19d6ebef188b712adbea75aa11f83f8b0ea473
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that this isn’t actually optional, so there’s no
point in having it behind a flag, and that upstream recommend using
the GPLv2 Asmc rather than the previous Watcom‐licensed UASM.

Closes: #353119
---
 pkgs/tools/archivers/7zz/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
index ca8f8366f7f6..3c77688af4e9 100644
--- a/pkgs/tools/archivers/7zz/default.nix
+++ b/pkgs/tools/archivers/7zz/default.nix
@@ -2,9 +2,8 @@
 , lib
 , fetchzip
 
-  # Only useful on Linux x86/x86_64, and brings in non‐free Open Watcom
-, uasm
-, useUasm ? false
+  # Only used on x86/x86_64 Linux
+, asmc
 
   # RAR code is under non-free unRAR license
   # see the meta.license section below for more details
@@ -76,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
       "CC=${stdenv.cc.targetPrefix}cc"
       "CXX=${stdenv.cc.targetPrefix}c++"
     ]
-    ++ lib.optionals useUasm [ "MY_ASM=uasm" ]
     # We need at minimum 10.13 here because of utimensat, however since
     # we need a bump anyway, let's set the same minimum version as the one in
     # aarch64-darwin so we don't need additional changes for it
@@ -85,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals (!enableUnfree) [ "DISABLE_RAR_COMPRESS=true" ]
     ++ lib.optionals (stdenv.hostPlatform.isMinGW) [ "IS_MINGW=1" "MSYSTEM=1" ];
 
-  nativeBuildInputs = lib.optionals useUasm [ uasm ];
+  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86) [ asmc ];
 
   setupHook = ./setup-hook.sh;
 
