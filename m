From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kernel: add hid_corsair to initrd modules
Date: Thu, 04 Apr 2024 05:15:43 +0000
Message-ID: <301441.patch.4c22a3c859a8@nixpkgs.nixlore.dev>
In-Reply-To: <301441@nixpkgs.nixlore.dev>
References: <301441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301441/commits/4c22a3c859a89f325cb1217f5b7c42798c8da5bd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as all the other HID drivers, otherwise Corsair keyboards do not
work before the switch to stage2 without custom configuration.

(cherry picked from commit b8b53fdf37710b1c1b58b9a17e2649355dbee938)
---
 nixos/modules/system/boot/kernel.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index a46331ccd431..cab63032992b 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -292,6 +292,7 @@ in
             "usbhid"
             "hid_generic" "hid_lenovo" "hid_apple" "hid_roccat"
             "hid_logitech_hidpp" "hid_logitech_dj" "hid_microsoft" "hid_cherry"
+            "hid_corsair"
 
           ] ++ optionals pkgs.stdenv.hostPlatform.isx86 [
             # Misc. x86 keyboard stuff.
