From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x2vnc: set C standard
Date: Wed, 31 Jul 2024 01:46:03 +0000
Message-ID: <331184.patch.6c42ac102640@nixpkgs.nixlore.dev>
In-Reply-To: <331184@nixpkgs.nixlore.dev>
References: <331184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331184/commits/6c42ac102640198fd0f50e155ed95dcdd3a4cb71
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the older standard. New compilers can't handle the old source.

(cherry picked from commit 8d8a0e2a378479cab9f01ec7b3ac1c51f498ea20)
---
 pkgs/tools/X11/x2vnc/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/x2vnc/default.nix b/pkgs/tools/X11/x2vnc/default.nix
index bb8525d30916..8debbae2d385 100644
--- a/pkgs/tools/X11/x2vnc/default.nix
+++ b/pkgs/tools/X11/x2vnc/default.nix
@@ -9,9 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "00bh9j3m6snyd2fgnzhj5vlkj9ibh69gfny9bfzlxbnivb06s1yw";
   };
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
+
   buildInputs = with xorg; [
-      libX11 xorgproto libXext libXrandr
-    ];
+    libX11 xorgproto libXext libXrandr
+  ];
 
   hardeningDisable = [ "format" ];
 
