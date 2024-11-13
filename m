From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] picom: add update script
Date: Wed, 13 Nov 2024 08:20:02 +0000
Message-ID: <355617.patch.d022b09c816b@nixpkgs.nixlore.dev>
In-Reply-To: <355617@nixpkgs.nixlore.dev>
References: <355617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355617/commits/d022b09c816b399eb773677987425835b5f90f54
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pi/picom/package.nix b/pkgs/by-name/pi/picom/package.nix
index 8646eed571c1..b85254b07bc3 100644
--- a/pkgs/by-name/pi/picom/package.nix
+++ b/pkgs/by-name/pi/picom/package.nix
@@ -30,6 +30,7 @@
   xorgproto,
   xwininfo,
   withDebug ? false,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -100,6 +101,10 @@ stdenv.mkDerivation (finalAttrs: {
       cp -r ../src $out/
     '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Fork of XCompMgr, a sample compositing manager for X servers";
     longDescription = ''
