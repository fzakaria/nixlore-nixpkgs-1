From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: fix electron not being able to find libGL
Date: Sun, 21 Jan 2024 14:08:24 +0000
Message-ID: <282595.patch.541dd115b419@nixpkgs.nixlore.dev>
In-Reply-To: <282595@nixpkgs.nixlore.dev>
References: <282595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282595/commits/541dd115b419cbbabf31eb034cf09eab182931ca
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/obsidian/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 5ef2cbd99f45..a5718c41d024 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchurl
 , lib
+, libGL
 , makeWrapper
 , electron
 , makeDesktopItem
@@ -51,6 +52,7 @@ let
       runHook preInstall
       mkdir -p $out/bin
       makeWrapper ${electron}/bin/electron $out/bin/obsidian \
+        --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ libGL ]}" \
         --add-flags $out/share/obsidian/app.asar \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}"
       install -m 444 -D resources/app.asar $out/share/obsidian/app.asar
