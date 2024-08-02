From: =?utf-8?q?=E6=B1=90?= <31800073+Parsifa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: add direct-headers lib for Nixos-wsl's GPU output
Date: Fri, 02 Aug 2024 19:40:27 +0000
Message-ID: <331842.patch.01b39e6f48a4@nixpkgs.nixlore.dev>
In-Reply-To: <331842@nixpkgs.nixlore.dev>
References: <331842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331842/commits/01b39e6f48a468dd19ed1c850f8e419e524b0134
X-GitHub-Login: Parsifa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastfetch/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index d11bc1cc21eb..c70cf06c08dc 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -7,6 +7,7 @@
 , dbus
 , dconf
 , ddcutil
+, directx-headers
 , glib
 , hwdata
 , imagemagick_light
@@ -76,6 +77,7 @@ stdenv'.mkDerivation (finalAttrs: {
     dbus
     dconf
     ddcutil
+    directx-headers
     glib
     hwdata
     libdrm
@@ -120,7 +122,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeOptionType "filepath" "CMAKE_INSTALL_SYSCONFDIR" "${placeholder "out"}/etc")
-    (lib.cmakeBool "ENABLE_DIRECTX_HEADERS" false)
+    (lib.cmakeBool "ENABLE_DIRECTX_HEADERS" true)
     (lib.cmakeBool "ENABLE_DRM" false)
     (lib.cmakeBool "ENABLE_IMAGEMAGICK6" false)
     (lib.cmakeBool "ENABLE_OSMESA" false)
