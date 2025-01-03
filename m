From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/klipper: restart when config changes
Date: Fri, 03 Jan 2025 19:42:48 +0000
Message-ID: <370704.patch.434cbc672b5e@nixpkgs.nixlore.dev>
In-Reply-To: <370704@nixpkgs.nixlore.dev>
References: <370704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370704/commits/434cbc672b5e63e1f13cebf4ad02e276db27d3e4
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 7bd65301bfee..f134c4455b07 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -209,6 +209,8 @@ in
           popd
         '';
 
+        restartTriggers = lib.optional (!cfg.mutableConfig) [ printerConfig ];
+
         serviceConfig =
           {
             ExecStart = "${cfg.package}/bin/klippy ${klippyArgs} ${cfg.configDir}/printer.cfg";
