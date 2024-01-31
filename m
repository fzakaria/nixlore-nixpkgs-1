From: "Pablo Andres Dealbera" <dealberapablo07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/photoprism: use nsenter to call photoprism bin with correct UID and PID
Date: Wed, 31 Jan 2024 19:52:44 +0000
Message-ID: <285346.patch.1841a32db850@nixpkgs.nixlore.dev>
In-Reply-To: <285346@nixpkgs.nixlore.dev>
References: <285346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285346/commits/1841a32db8508a3325a021eebed4b2c6838082e6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bb40443e7790d568058be9b8cd4a8e667b520f34)
---
 nixos/modules/services/web-apps/photoprism.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
index 423ad5375baa..1a0ce6c078da 100644
--- a/nixos/modules/services/web-apps/photoprism.nix
+++ b/nixos/modules/services/web-apps/photoprism.nix
@@ -18,6 +18,9 @@ let
     in
     pkgs.writeShellScript "manage" ''
       ${setupEnv}
+      eval "$(${config.systemd.package}/bin/systemctl show -pUID,MainPID photoprism.service | ${pkgs.gnused}/bin/sed "s/UID/ServiceUID/")"
+      exec ${pkgs.util-linux}/bin/nsenter \
+        -t $MainPID -m -S $ServiceUID -G $ServiceUID --wdns=${cfg.storagePath} \
       exec ${cfg.package}/bin/photoprism "$@"
     '';
 in
