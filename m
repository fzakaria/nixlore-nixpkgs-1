From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] netboot: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:42 +0000
Message-ID: <600993.patch.80006ce47fa9@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/80006ce47fa900c3ab725a63a9264caf8e430cf9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netboot/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netboot/package.nix b/pkgs/by-name/ne/netboot/package.nix
index 50282491bd35..ec42811fe254 100644
--- a/pkgs/by-name/ne/netboot/package.nix
+++ b/pkgs/by-name/ne/netboot/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   bison,
   lzo,
@@ -17,8 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-4HFIsMOW+owsVCOZt5pq2q+oRoS5fAmR/R2sx/dKgCc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ bison ];
+
   buildInputs = [
-    bison
+    bashNonInteractive # Shebang of lib/netboot/instdrv
     lzo
     db4
   ];
