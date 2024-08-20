From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: 2024.4.133 -> 2024.6.497
Date: Tue, 20 Aug 2024 17:37:24 +0000
Message-ID: <336116.patch.5cce43be8f9e@nixpkgs.nixlore.dev>
In-Reply-To: <336116@nixpkgs.nixlore.dev>
References: <336116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336116/commits/5cce43be8f9e280261dc7c7dacb5201a2c6de9e4
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cloudflare-warp/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/cloudflare-warp/default.nix b/pkgs/tools/networking/cloudflare-warp/default.nix
index 0f6207a53e75..49dc5786ab0a 100644
--- a/pkgs/tools/networking/cloudflare-warp/default.nix
+++ b/pkgs/tools/networking/cloudflare-warp/default.nix
@@ -10,11 +10,13 @@
 , makeDesktopItem
 , makeWrapper
 , nftables
+, nss
+, openssl_3_2
 }:
 
 stdenv.mkDerivation rec {
   pname = "cloudflare-warp";
-  version = "2024.4.133";
+  version = "2024.6.497";
 
   suffix = {
     aarch64-linux = "arm64";
@@ -22,10 +24,10 @@ stdenv.mkDerivation rec {
   }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   src = fetchurl {
-    url = "https://pkg.cloudflareclient.com/pool/jammy/main/c/cloudflare-warp/cloudflare-warp_${version}-1_${suffix}.deb";
+    url = "https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/cloudflare-warp_${version}-1_${suffix}.deb";
     hash = {
-      aarch64-linux = "sha256-qua+aL4+yvpTBGCVUS1rzJX1KZ3DeaW9Bce9lYWvWOM=";
-      x86_64-linux = "sha256-xZhyYDMjcv8SLfYwclvWBqPDETbeaxiA6jFCg3Nv5gc=";
+      aarch64-linux = "sha256-j0D1VcPCJpp0yoK6GjuKKwTVNEqKgr9+6X1AfBbsXAg=";
+      x86_64-linux = "sha256-y+1TQ/QzzjkorSscB2+QBYR81IowKWcgSoUm1Nz9Gts=";
     }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
@@ -40,6 +42,8 @@ stdenv.mkDerivation rec {
     dbus
     gtk3
     libpcap
+    openssl_3_2
+    nss
     stdenv.cc.cc.lib
   ];
 
