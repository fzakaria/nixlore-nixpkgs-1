From: "mrzenc" <128094972+mrzenc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix WPA2-PSK / WPA3-SAE authentication on devices with brcmfmac driver
Date: Fri, 09 Aug 2024 14:54:16 +0000
Message-ID: <333475.patch.c0e87cc79dd4@nixpkgs.nixlore.dev>
In-Reply-To: <333475@nixpkgs.nixlore.dev>
References: <333475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333475/commits/c0e87cc79dd43f1dd8b56a92fa1e61b2e3d1cf15
X-GitHub-Login: mrzenc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/wpa_supplicant/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index f163978b9512..9deef0f8a32d 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchurl, openssl, pkg-config, libnl
-, nixosTests, wpa_supplicant_gui
+{ lib, stdenv, fetchurl, fetchpatch, openssl, pkg-config
+, libnl, nixosTests, wpa_supplicant_gui
 , dbusSupport ? !stdenv.hostPlatform.isStatic, dbus
 , withReadline ? true, readline
 , withPcsclite ? !stdenv.hostPlatform.isStatic, pcsclite
@@ -16,6 +16,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-kS6gb3TjCo42+7aAZNbN/yGNjVkdsPxddd7myBrH/Ao=";
   };
 
+  patches = [
+    # Fix WPA2-PSK / WPA3-SAE authentication on devices with brcmfmac driver
+    (fetchpatch {
+      name = "mark-authorization-completed-on-driver-indication-during-4-way-hs-offload.patch";
+      url = "https://w1.fi/cgit/hostap/patch/?id=41638606054a09867fe3f9a2b5523aa4678cbfa5";
+      sha256 = "sha256-X6mBbj7BkW66aYeSCiI3JKBJv10etLQxaTRfRgwsFmM=";
+      revert = true;
+    })
+  ];
+
   # TODO: Patch epoll so that the dbus actually responds
   # TODO: Figure out how to get privsep working, currently getting SIGBUS
   extraConfig = ''
