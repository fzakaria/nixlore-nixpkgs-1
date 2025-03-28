From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libowfat: mark cross as broken
Date: Fri, 28 Mar 2025 08:39:10 +0000
Message-ID: <393933.patch.fae641502513@nixpkgs.nixlore.dev>
In-Reply-To: <393933@nixpkgs.nixlore.dev>
References: <393933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393933/commits/fae641502513324cece5202570bcc487bd6be464
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libowfat/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libowfat/package.nix b/pkgs/by-name/li/libowfat/package.nix
index b1ce3864dd16..99aefdd2590c 100644
--- a/pkgs/by-name/li/libowfat/package.nix
+++ b/pkgs/by-name/li/libowfat/package.nix
@@ -22,7 +22,10 @@ stdenv.mkDerivation rec {
     make headers
   '';
 
-  makeFlags = [ "prefix=$(out)" ];
+  makeFlags = [
+    "prefix=$(out)"
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
   enableParallelBuilding = true;
 
   meta = with lib; {
@@ -30,5 +33,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.fefe.de/libowfat/";
     license = licenses.gpl2;
     platforms = platforms.linux;
+    # build tool "json" is built for the host platform
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 }
