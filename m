From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/42] dolphin-emu: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:20:04 +0000
Message-ID: <579597.patch.504e4c897665@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/504e4c8976654f2b00278a328728719fa44097a9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/do/dolphin-emu/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 08cdf9742135..91c0f413efe1 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -266,6 +266,11 @@ stdenv.mkDerivation (
       lib.optionalString stdenv.hostPlatform.isLinux ''
         install -Dm644 $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
       ''
+      + lib.optionalString (stdenv.hostPlatform.isLinux && !isPrimehack) ''
+        install -Dm644 -t $out/share/metainfo Flatpak/org.DolphinEmu.dolphin-emu.metainfo.xml
+        substituteInPlace $out/share/metainfo/org.DolphinEmu.dolphin-emu.metainfo.xml \
+          --replace-fail '<release version="${finalAttrs.version}" date="1980-01-01"/>' ""
+      ''
       + lib.optionalString stdenv.hostPlatform.isDarwin ''
         # Only gets installed automatically if the standalone executable is used
         appName=${variantInfo.darwinAppName}
