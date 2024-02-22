From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] memstreamHook: fix for derivations that call gcc/clang as assembler
Date: Thu, 22 Feb 2024 01:21:53 +0000
Message-ID: <290527.patch.a7c5b443073a@nixpkgs.nixlore.dev>
In-Reply-To: <290527@nixpkgs.nixlore.dev>
References: <290527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290527/commits/a7c5b443073adee0b770bddda64c1c83f9dab509
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/memstream/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/memstream/default.nix b/pkgs/development/libraries/memstream/default.nix
index 90505a56a931..dfe1e22cdac0 100644
--- a/pkgs/development/libraries/memstream/default.nix
+++ b/pkgs/development/libraries/memstream/default.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation rec {
 
   postBuild = ''
     $AR rcs libmemstream.a memstream.o
+    sed -i memstream.h \
+      -e '1i#ifndef __ASSEMBLER__' \
+      -e '$a#endif'
   '';
 
   doCheck = true;
