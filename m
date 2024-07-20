From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sysusers: disallow hashedPasswordFile
Date: Sat, 20 Jul 2024 19:40:07 +0000
Message-ID: <328727.patch.45623424fd36@nixpkgs.nixlore.dev>
In-Reply-To: <328727@nixpkgs.nixlore.dev>
References: <328727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328727/commits/45623424fd3619c948a1d17adf806540ea04d16b
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/sysusers.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
index 476251e14045..c978b1d8ba71 100644
--- a/nixos/modules/system/boot/systemd/sysusers.nix
+++ b/nixos/modules/system/boot/systemd/sysusers.nix
@@ -90,6 +90,11 @@ in
         assertion = config.users.mutableUsers -> config.system.etc.overlay.enable;
         message = "config.users.mutableUsers requires config.system.etc.overlay.enable.";
       }
+      {
+        assertion = !config.users.mutableUsers ->
+          ! builtins.any lib.id (lib.mapAttrsToList (_: opts: opts.hashedPasswordFile != null) config.users.users);
+        message = "systemd-sysusers is incompatible with hashedPasswordFile, as the sysusers module does not currently support reading secrets at activation time";
+      }
     ];
 
     systemd = lib.mkMerge [
