From: "Nigel Rook" <nigelrook@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Support non-standard console modes other than "2"
Date: Fri, 23 Aug 2024 19:19:33 +0000
Message-ID: <336842.patch.33a7c2563976@nixpkgs.nixlore.dev>
In-Reply-To: <336842@nixpkgs.nixlore.dev>
References: <336842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336842/commits/33a7c25639767a46cc69e7c3215fe8a1b30e7458
X-GitHub-Login: NigelRook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/systemd-boot/systemd-boot.nix       | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index bc32b15e52b2..3784c89cba58 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -214,7 +214,10 @@ in {
     consoleMode = mkOption {
       default = "keep";
 
-      type = types.enum [ "0" "1" "2" "auto" "max" "keep" ];
+      type = types.oneOf [
+        (types.enum [ "0" "1" "2" "auto" "max" "keep" ])
+        (types.strMatching "[[:digit:]]+")
+      ];
 
       description = ''
         The resolution of the console. The following values are valid:
@@ -222,6 +225,8 @@ in {
         - `"0"`: Standard UEFI 80x25 mode
         - `"1"`: 80x50 mode, not supported by all devices
         - `"2"`: The first non-standard mode provided by the device firmware, if any
+        - Any other number (as a string) - non-standard mode provided by the device firmware
+        - `"nnn"`: (Where nnn is any positive integer)
         - `"auto"`: Pick a suitable mode automatically using heuristics
         - `"max"`: Pick the highest-numbered available mode
         - `"keep"`: Keep the mode selected by firmware (the default)
