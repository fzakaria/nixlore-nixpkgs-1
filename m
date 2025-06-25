From: "Joshua Manchester" <JManch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/upower: fix service not auto-starting
Date: Wed, 25 Jun 2025 21:32:26 +0000
Message-ID: <420045.patch.15fe436b5752@nixpkgs.nixlore.dev>
In-Reply-To: <420045@nixpkgs.nixlore.dev>
References: <420045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420045/commits/15fe436b5752c6cf83d6dd9a2ccc60598616f28f
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/upower.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
index 8853ea9c1a83..d1c3de0a3c6a 100644
--- a/nixos/modules/services/hardware/upower.nix
+++ b/nixos/modules/services/hardware/upower.nix
@@ -247,6 +247,8 @@ in
 
     systemd.packages = [ cfg.package ];
 
+    systemd.services.upower.wantedBy = [ "graphical.target" ];
+
     environment.etc."UPower/UPower.conf".text = lib.generators.toINI { } {
       UPower = {
         EnableWattsUpPro = cfg.enableWattsUpPro;
