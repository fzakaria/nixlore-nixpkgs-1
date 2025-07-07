From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/malloc: add tcmalloc backend
Date: Mon, 07 Jul 2025 02:48:00 +0000
Message-ID: <423081.patch.80583dd2110b@nixpkgs.nixlore.dev>
In-Reply-To: <423081@nixpkgs.nixlore.dev>
References: <423081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423081/commits/80583dd2110bf4ba1dc1941017f06977a27a2aa4
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 nixos/modules/config/malloc.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
index a6ed98299c5a..c5f6c5468357 100644
--- a/nixos/modules/config/malloc.nix
+++ b/nixos/modules/config/malloc.nix
@@ -70,12 +70,21 @@ let
     };
 
     rpmalloc = {
-      libPath = "${pkgs.rpmalloc}/lib/libmimallocwrap.so";
+      libPath = "${pkgs.rpmalloc}/lib/librpmalloc.so";
       description = ''
         Public domain cross platform lock free thread caching 16-byte
         aligned memory allocator implemented in C."
       '';
     };
+
+    tcmalloc = {
+      libPath = "${pkgs.gperftools}/lib/libtcmalloc.so";
+      description = ''
+        TCMalloc is Google's customized implementation of C's malloc() and
+        C++'s operator new used for memory allocation within [their] C and C++ code.
+        TCMalloc is a fast, multi-threaded malloc implementation.
+      '';
+    };
   };
 
   providerConf = providers.${cfg.provider};
