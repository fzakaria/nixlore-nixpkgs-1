From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/envision: Add udev rules
Date: Tue, 09 Jul 2024 02:21:26 +0000
Message-ID: <325697.patch.e3e16de91097@nixpkgs.nixlore.dev>
In-Reply-To: <325697@nixpkgs.nixlore.dev>
References: <325697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325697/commits/e3e16de9109785ce1278273a566622e2c814950b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/envision.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/programs/envision.nix b/nixos/modules/programs/envision.nix
index 8849420a6b5f..56acd83d7daf 100644
--- a/nixos/modules/programs/envision.nix
+++ b/nixos/modules/programs/envision.nix
@@ -31,6 +31,14 @@ in
       };
     };
 
+    services.udev = {
+      enable = true;
+      packages = with pkgs; [
+        android-udev-rules
+        xr-hardware
+      ];
+    };
+
     environment.systemPackages = [ cfg.package ];
 
     networking.firewall = lib.mkIf cfg.openFirewall {
