From: "polygon" <polygon@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dog: fix build with gcc14
Date: Thu, 27 Mar 2025 20:43:38 +0000
Message-ID: <393822.patch.de5788a14f5e@nixpkgs.nixlore.dev>
In-Reply-To: <393822@nixpkgs.nixlore.dev>
References: <393822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393822/commits/de5788a14f5e9bdb64669b55d101d067cd363ae8
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds include of time.h to fix implicit declaration error
---
 pkgs/by-name/do/dog/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dog/package.nix b/pkgs/by-name/do/dog/package.nix
index 9a58dd08cebe..3d58405bee9a 100644
--- a/pkgs/by-name/do/dog/package.nix
+++ b/pkgs/by-name/do/dog/package.nix
@@ -15,7 +15,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "gcc" "$CC"
+      --replace-fail "gcc" "$CC"
+    sed -i '40i #include <time.h>' dog.c
   '';
 
   installPhase = ''
