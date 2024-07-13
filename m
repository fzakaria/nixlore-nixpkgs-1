From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pkgsCross.mingwW64.libgcrypt: fix build
Date: Sat, 13 Jul 2024 18:26:55 +0000
Message-ID: <326880.patch.329c0ccc8036@nixpkgs.nixlore.dev>
In-Reply-To: <326880@nixpkgs.nixlore.dev>
References: <326880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326880/commits/329c0ccc80361b065d5cd958a3906fa288851dd6
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgcrypt/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
index ac8323ceb21e..6a089cf1a09b 100644
--- a/pkgs/development/libraries/libgcrypt/default.nix
+++ b/pkgs/development/libraries/libgcrypt/default.nix
@@ -47,9 +47,11 @@ stdenv.mkDerivation rec {
   # aarch64
   configurePlatforms = [ "host" "build" ];
 
-  postConfigure = ''
+  postConfigure = lib.optionalString (!stdenv.hostPlatform.isMinGW) ''
     sed -i configure \
         -e 's/NOEXECSTACK_FLAGS=$/NOEXECSTACK_FLAGS="-Wa,--noexecstack"/'
+  '' + lib.optionalString stdenv.hostPlatform.isMinGW ''
+    export LDFLAGS+='-z noexecstack'
   '';
 
   enableParallelBuilding = true;
