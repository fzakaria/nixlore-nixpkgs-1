From: "Stu Small" <stuart.alan.small@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/power-profiles-daemon: Add assertion with auto-cpufreq
Date: Sat, 08 Jun 2024 19:02:22 +0000
Message-ID: <318342.patch.12bd55a1a346@nixpkgs.nixlore.dev>
In-Reply-To: <318342@nixpkgs.nixlore.dev>
References: <318342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318342/commits/12bd55a1a346d773224e318a225c62f7f50aa3ee
X-GitHub-Login: stusmall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

auto-cpufreq is similar to tlp in that it shouldn't be run with
power-profiles-daemon.  There functionality can conflict and bugs can
show up.  On my system this materialized by auto-cpufreq frequently
shutting down, but there may be other consequences.

This change follows the same pattern as the tlp assertion
---
 nixos/modules/services/hardware/power-profiles-daemon.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/hardware/power-profiles-daemon.nix b/nixos/modules/services/hardware/power-profiles-daemon.nix
index 05e5b7a00b42..7651c65b9f18 100644
--- a/nixos/modules/services/hardware/power-profiles-daemon.nix
+++ b/nixos/modules/services/hardware/power-profiles-daemon.nix
@@ -39,6 +39,12 @@ in
           which conflicts with services.tlp.enable = true;
         '';
       }
+      { assertion = !config.services.auto-cpufreq.enable;
+        message = ''
+          You have set services.power-profiles-daemon.enable = true;
+          which conflicts with services.auto-cpufreq.enable = true;
+        '';
+      }
     ];
 
     environment.systemPackages = [ cfg.package ];
