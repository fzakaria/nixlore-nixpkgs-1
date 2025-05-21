From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upnp-router-control: 0.3.4 -> 0.3.5
Date: Wed, 21 May 2025 21:21:33 +0000
Message-ID: <409557.patch.2561a055c7af@nixpkgs.nixlore.dev>
In-Reply-To: <409557@nixpkgs.nixlore.dev>
References: <409557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409557/commits/2561a055c7afd378588742e15e66c8001a6da1dd
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upnp-router-control/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/up/upnp-router-control/package.nix b/pkgs/by-name/up/upnp-router-control/package.nix
index a837a922b060..79cd8b8566f0 100644
--- a/pkgs/by-name/up/upnp-router-control/package.nix
+++ b/pkgs/by-name/up/upnp-router-control/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "upnp-router-control";
-  version = "0.3.4";
+  version = "0.3.5";
 
   src = fetchzip {
     url = "https://launchpad.net/upnp-router-control/trunk/${finalAttrs.version}/+download/upnp-router-control-${finalAttrs.version}.tar.xz";
-    hash = "sha256-28F/OB2fHemn7HLVFEDmefRA5AsEaQKy+Qbcv75z9w0=";
+    hash = "sha256-+yJzULNdzBkUw2EbHXoAbR9B/P0d6n8T7ojlYIrKgto=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     gupnp_1_6
   ];
 
-  meta = with lib; {
+  meta = {
     # also https://gitlab.gnome.org/DnaX/upnp-router-control
     homepage = "https://launchpad.net/upnp-router-control";
     description = "Access some parameters of the router and manage port forwarding";
@@ -46,9 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
       the network speed, the external IP and the model name.
       It can manage port forwarding through a simple GUI interface.
     '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
     mainProgram = "upnp-router-control";
   };
 })
