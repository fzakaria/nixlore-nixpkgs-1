From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openrgb: fix issue for G502
Date: Sat, 22 Feb 2025 11:09:42 +0000
Message-ID: <384212.patch.b3cc75afb658@nixpkgs.nixlore.dev>
In-Reply-To: <384212@nixpkgs.nixlore.dev>
References: <384212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384212/commits/b3cc75afb658e8ec35dca04efdd0edc2b822064e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/openrgb.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/openrgb.nix b/nixos/modules/services/hardware/openrgb.nix
index ec5750a22904..2f29d4a1de88 100644
--- a/nixos/modules/services/hardware/openrgb.nix
+++ b/nixos/modules/services/hardware/openrgb.nix
@@ -54,6 +54,8 @@ in
 
     systemd.services.openrgb = {
       description = "OpenRGB server daemon";
+      after = [ "network.target" ];
+      wants = [ "dev-usb.device" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         StateDirectory = "OpenRGB";
