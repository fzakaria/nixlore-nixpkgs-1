From: "Armin Mahdilou" <Armin.Mahdilou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winbox: add UDP port range
Date: Tue, 24 Jun 2025 21:32:22 +0000
Message-ID: <419696.patch.f1dc4ca736b8@nixpkgs.nixlore.dev>
In-Reply-To: <419696@nixpkgs.nixlore.dev>
References: <419696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419696/commits/f1dc4ca736b8a8f8a81a63df892dbcb7c3e5475f
X-GitHub-Login: 1nv0k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wine needs to listen to UDP ports 40k to 50k. Winbox can
use these ports to discover and connect.

Signed-off-by: Armin Mahdilou <Armin.Mahdilou@gmail.com>
---
 nixos/modules/programs/winbox.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/winbox.nix b/nixos/modules/programs/winbox.nix
index d4be0a08d871..e0643030166b 100644
--- a/nixos/modules/programs/winbox.nix
+++ b/nixos/modules/programs/winbox.nix
@@ -24,6 +24,14 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
-    networking.firewall.allowedUDPPorts = lib.optionals cfg.openFirewall [ 5678 ];
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedUDPPorts = [ 5678 ];
+      allowedUDPPortRanges = [
+        {
+          from = 40000;
+          to = 50000;
+        }
+      ];
+    };
   };
 }
