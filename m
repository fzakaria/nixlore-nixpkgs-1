From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/42] dolphin-emu: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:20:04 +0000
Message-ID: <579597.patch.4559ccbaefcf@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/4559ccbaefcf540424940e2ddeeb93365f2f26b9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027092004.-O9FCsdywTGYZXXseJwTVOHRPqyN1_yWeNVVvZtN-QU@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/do/dolphin-emu/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 08cdf9742135..1d42c70eb69d 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -266,6 +266,12 @@ stdenv.mkDerivation (
       lib.optionalString stdenv.hostPlatform.isLinux ''
         install -Dm644 $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
       ''
+      + lib.optionalString (stdenv.hostPlatform.isLinux && !isPrimehack) ''
+        install -Dm644 -t $out/share/metainfo Flatpak/org.DolphinEmu.dolphin-emu.metainfo.xml
+        # remove the generated release, which has the SOURCE_DATE_EPOCH date
+        substituteInPlace $out/share/metainfo/org.DolphinEmu.dolphin-emu.metainfo.xml \
+          --replace-fail '<release version="${finalAttrs.version}" date="1980-01-01"/>' ""
+      ''
       + lib.optionalString stdenv.hostPlatform.isDarwin ''
         # Only gets installed automatically if the standalone executable is used
         appName=${variantInfo.darwinAppName}
