From: "Youwen Wu" <youwenw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: revert mesa -> libgbm
Date: Fri, 17 Jan 2025 01:35:53 +0000
Message-ID: <374422.patch.ecb348c90920@nixpkgs.nixlore.dev>
In-Reply-To: <374422@nixpkgs.nixlore.dev>
References: <374422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374422/commits/ecb348c909207b16aa227bfb98f20d080b565051
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts changes made to Hyprland in
d209d800b7df2d4b05ea1266b14a47cba5da129b leading to crashes on Asahi
Linux systems.
---
 pkgs/by-name/hy/hyprland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index ad06666d3237..44f1c42e6940 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -25,7 +25,7 @@
   libinput,
   libuuid,
   libxkbcommon,
-  libgbm,
+  mesa,
   pango,
   pciutils,
   pkgconf,
@@ -153,7 +153,7 @@ customStdenv.mkDerivation (finalAttrs: {
       libinput
       libuuid
       libxkbcommon
-      libgbm
+      mesa
       pango
       pciutils
       re2
