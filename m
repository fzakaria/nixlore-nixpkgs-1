From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/console: Fix systemd-vconsole-setup
Date: Wed, 27 Mar 2024 09:55:02 +0000
Message-ID: <299456.patch.ed6c1b08f9ff@nixpkgs.nixlore.dev>
In-Reply-To: <299456@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456/commits/ed6c1b08f9ff07d6e10406650b4924874a2757ec
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 571f723a823f..74653918f893 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -189,6 +189,9 @@ in
             "/etc/kbd/keymaps" = lib.mkIf (!cfg.earlySetup) {
               source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/keymaps";
             };
+            "/etc/kbd/consolefonts" = lib.mkIf (!cfg.earlySetup && cfg.font != null) {
+              source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/consolefonts";
+            };
           };
           boot.initrd.systemd.additionalUpstreamUnits = [
             "systemd-vconsole-setup.service"
