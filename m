From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tinyemu: mark broken on Darwin
Date: Sun, 17 Nov 2024 22:07:04 +0000
Message-ID: <356820.patch.eeb1a225c646@nixpkgs.nixlore.dev>
In-Reply-To: <356820@nixpkgs.nixlore.dev>
References: <356820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356820/commits/eeb1a225c6462c4160a0802ca1485a9779d8a259
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never built successfully on Darwin:

In file included from virtio.c:31:
./cutils.h:94:10: fatal error: 'byteswap.h' file not found
         ^~~~~~~~~~~~
1 error generated.
make: *** [Makefile:129: virtio.o] Error 1
---
 pkgs/by-name/ti/tinyemu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tinyemu/package.nix b/pkgs/by-name/ti/tinyemu/package.nix
index b36a0462c9d1..71a62a2852f8 100644
--- a/pkgs/by-name/ti/tinyemu/package.nix
+++ b/pkgs/by-name/ti/tinyemu/package.nix
@@ -65,5 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
