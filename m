From: "Straying" <dingdang66686@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl:add vulkan-loader
Date: Sat, 11 Jan 2025 15:16:19 +0000
Message-ID: <372956.patch.4a68d9cdcdfb@nixpkgs.nixlore.dev>
In-Reply-To: <372956@nixpkgs.nixlore.dev>
References: <372956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372956/commits/4a68d9cdcdfbb53172c528a6e6bf7d41ba988a34
X-GitHub-Login: dingdang66686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

referring to #303880 to support VulkanMod.
---
 pkgs/by-name/hm/hmcl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index afb655764d9e..be062275fade 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -14,6 +14,7 @@
 , libglvnd
 , alsa-lib
 , wayland
+, vulkan-loader
 , libpulseaudio
 , gobject-introspection
 }:
@@ -75,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
           glib
           openal
           libglvnd
+          vulkan-loader
         ] ++ lib.optionals stdenv.hostPlatform.isLinux [
           xorg.libX11
           xorg.libXxf86vm
