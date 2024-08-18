From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] nixos/installer.scan: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:15 +0000
Message-ID: <335631.patch.de2bbebb7f12@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/de2bbebb7f126974d20cf2fe41232b520bb74e58
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/scan/detected.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/installer/scan/detected.nix b/nixos/modules/installer/scan/detected.nix
index 5c5fba56f517..d66ee8983d6b 100644
--- a/nixos/modules/installer/scan/detected.nix
+++ b/nixos/modules/installer/scan/detected.nix
@@ -1,11 +1,8 @@
 # List all devices which are detected by nixos-generate-config.
 # Common devices are enabled by default.
 { lib, ... }:
-
-with lib;
-
 {
-  config = mkDefault {
+  config = lib.mkDefault {
     # Common firmware, i.e. for wifi cards
     hardware.enableRedistributableFirmware = true;
   };
