From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] snapshot: fix build with new glycinPathsPatch
Date: Wed, 11 Jun 2025 15:50:10 +0000
Message-ID: <415883.patch.ed5f7cfd5a55@nixpkgs.nixlore.dev>
In-Reply-To: <415883@nixpkgs.nixlore.dev>
References: <415883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415883/commits/ed5f7cfd5a55dc265575114810ead33d091212e6
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snapshot/package.nix b/pkgs/by-name/sn/snapshot/package.nix
index 0bd79455bc32..3cfc7833072c 100644
--- a/pkgs/by-name/sn/snapshot/package.nix
+++ b/pkgs/by-name/sn/snapshot/package.nix
@@ -31,10 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OTF2hZogt9I138MDAxuiDGhkQRBpiNyRHdkbe21m4f0=";
   };
 
-  patches = [
+  preConfigure = ''
     # Fix paths in glycin library
-    glycin-loaders.passthru.glycinPathsPatch
-  ];
+    patch -d vendor -p1 ${glycin-loaders.passthru.glycinPathsPatch}
+  '';
 
   nativeBuildInputs = [
     cargo
