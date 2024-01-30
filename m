From: "tschai-yim" <89387771+tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] obsidian: add libglvnd library path
Date: Tue, 30 Jan 2024 09:43:35 +0000
Message-ID: <284971.patch.d39d9fc85b35@nixpkgs.nixlore.dev>
In-Reply-To: <284971@nixpkgs.nixlore.dev>
References: <284971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284971/commits/d39d9fc85b35e9d9106974e5a2a431002a29b6ab
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #268490 for Obsidian. Implementation inspired by the Insomnia derivation.
---
 pkgs/applications/misc/obsidian/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 5ef2cbd99f45..516ed25ca502 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -8,6 +8,7 @@
 , writeScript
 , undmg
 , unzip
+, libglvnd
 }:
 let
   inherit (stdenv.hostPlatform) system;
@@ -28,6 +29,10 @@ let
     hash = if stdenv.isDarwin then "sha256-AXjzQwZxyRaI8mMU2EsNK0fRcXS7UNNBWPXeJzgomlY=" else "sha256-F7nqWOeBGGSmSVNTpcx3lHRejSjNeM2BBqS9tsasTvg=";
   };
 
+  runtimeLibs = lib.makeLibraryPath [
+    libglvnd
+  ];
+
   icon = fetchurl {
     url = "https://obsidian.md/images/obsidian-logo-gradient.svg";
     hash = "sha256-EZsBuWyZ9zYJh0LDKfRAMTtnY70q6iLK/ggXlplDEoA=";
@@ -52,7 +57,8 @@ let
       mkdir -p $out/bin
       makeWrapper ${electron}/bin/electron $out/bin/obsidian \
         --add-flags $out/share/obsidian/app.asar \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}"
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}" \
+        --prefix LD_LIBRARY_PATH : ${runtimeLibs}
       install -m 444 -D resources/app.asar $out/share/obsidian/app.asar
       install -m 444 -D resources/obsidian.asar $out/share/obsidian/obsidian.asar
       install -m 444 -D "${desktopItem}/share/applications/"* \
