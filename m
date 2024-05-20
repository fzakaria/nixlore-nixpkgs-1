From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xserver: add option enableTearFree
Date: Mon, 20 May 2024 11:55:38 +0000
Message-ID: <313105.patch.51f847654a10@nixpkgs.nixlore.dev>
In-Reply-To: <313105@nixpkgs.nixlore.dev>
References: <313105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313105/commits/51f847654a10bba73931d12012d24d2dc88878be
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 5a86d055c271..31c04054a3c7 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -453,6 +453,8 @@ in
         description = "Contents of the first Monitor section of the X server configuration file.";
       };
 
+      enableTearFree = mkEnableOption "the TearFree option in the first Device section";
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
@@ -812,6 +814,7 @@ in
           Section "Device"
             Identifier "Device-${driver.name}[0]"
             Driver "${driver.driverName or driver.name}"
+          ${indent (optionalString cfg.enableTearFree ''Option "TearFree" "true"'')}
           ${indent cfg.deviceSection}
           ${indent (driver.deviceSection or "")}
           ${indent xrandrDeviceSection}
