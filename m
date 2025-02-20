From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iodine: fix patches, misc cleanup
Date: Thu, 20 Feb 2025 19:40:24 +0000
Message-ID: <383742.patch.c0e121f4f62c@nixpkgs.nixlore.dev>
In-Reply-To: <383742@nixpkgs.nixlore.dev>
References: <383742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383742/commits/c0e121f4f62ca783cf6be3eb9cbe40e5e076ddc5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iodine/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iodine/package.nix b/pkgs/by-name/io/iodine/package.nix
index 3d993b3f1662..683708af9ebc 100644
--- a/pkgs/by-name/io/iodine/package.nix
+++ b/pkgs/by-name/io/iodine/package.nix
@@ -20,8 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ zlib ];
 
-  patchPhase = ''sed -i "s,/sbin/route,${nettools}/bin/route," src/tun.c'';
-
   env.NIX_CFLAGS_COMPILE = ''-DIFCONFIGPATH="${nettools}/bin/" -DROUTEPATH="${nettools}/bin/"'';
 
   installFlags = [ "prefix=\${out}" ];
@@ -31,9 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    homepage = "http://code.kryo.se/iodine/";
+    homepage = "https://code.kryo.se/iodine/";
     description = "Tool to tunnel IPv4 data through a DNS server";
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
+    maintainers = [ ];
   };
 })
