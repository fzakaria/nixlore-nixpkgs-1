From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: Allow setting arbitrary console modes
Date: Sun, 04 Aug 2024 13:07:29 +0000
Message-ID: <332239.patch.5faa9e1877c7@nixpkgs.nixlore.dev>
In-Reply-To: <332239@nixpkgs.nixlore.dev>
References: <332239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332239/commits/5faa9e1877c79085ede606880e69acbfa2cc4134
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/systemd-boot/systemd-boot.nix | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 85fcbb83cece..39d39fc01930 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -274,15 +274,16 @@ in
     consoleMode = mkOption {
       default = "keep";
 
-      type = types.enum [
-        "0"
-        "1"
-        "2"
-        "5"
-        "auto"
-        "max"
-        "keep"
-      ];
+      type =
+        with types;
+        either (enum [
+          "0"
+          "1"
+          "2"
+          "auto"
+          "max"
+          "keep"
+        ]) ints.unsigned;
 
       description = ''
         The resolution of the console. The following values are valid:
@@ -290,10 +291,15 @@ in
         - `"0"`: Standard UEFI 80x25 mode
         - `"1"`: 80x50 mode, not supported by all devices
         - `"2"`: The first non-standard mode provided by the device firmware, if any
-        - `"5"`: Applicable for SteamDeck where this mode represent horizontal mode
         - `"auto"`: Pick a suitable mode automatically using heuristics
         - `"max"`: Pick the highest-numbered available mode
         - `"keep"`: Keep the mode selected by firmware (the default)
+
+        Alternatively, an integer can be provided to select a specific mode,
+        with non-standard modes starting at 2.
+
+        Pressing "r" in systemd-boot will cycle through (and save) modes at runtime.
+        Pressing "R" will reset to the mode from the configuration.
       '';
     };
 
