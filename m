From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gitea/mailer: fix using sendmail
Date: Sun, 08 Jun 2025 09:52:59 +0000
Message-ID: <414965.patch.5684a9f7efb1@nixpkgs.nixlore.dev>
In-Reply-To: <414965@nixpkgs.nixlore.dev>
References: <414965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414965/commits/5684a9f7efb1bd2098e98058080fd8dfd7fd113f
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 ++
 nixos/modules/services/misc/gitea.nix         | 34 ++++++++++++++-----
 2 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 33da2dbb3990..86ea1202b2a6 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -92,6 +92,8 @@
 
 - `services.dnscrypt-proxy2` gains a `package` option to specify dnscrypt-proxy package to use.
 
+- `services.gitea` supports sending notifications with sendmail again. To do this, activate the parameter `services.gitea.mailerUseSendmail` and configure SMTP server.
+
 - `amdgpu` kernel driver overdrive mode can now be enabled by setting [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable) and customized through [hardware.amdgpu.overdrive.ppfeaturemask](#opt-hardware.amdgpu.overdrive.ppfeaturemask).
   This allows for fine-grained control over the GPU's performance and maybe required by overclocking softwares like Corectrl and Lact. These new options replace old options such as {option}`programs.corectrl.gpuOverclock.enable` and {option}`programs.tuxclocker.enableAMD`.
 
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 568a301232f9..f6cccd13f822 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -366,6 +366,15 @@ in
         description = "Path to a file containing the SMTP password.";
       };
 
+      mailerUseSendmail = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Use the operating system's sendmail command instead of SMTP.
+          Note: some sandbox settings will be disabled.
+        '';
+      };
+
       metricsTokenFile = mkOption {
         type = types.nullOr types.str;
         default = null;
@@ -652,9 +661,15 @@ in
           })
         ]);
 
-        mailer = mkIf (cfg.mailerPasswordFile != null) {
-          PASSWD = "#mailerpass#";
-        };
+        mailer = mkMerge [
+          (mkIf (cfg.mailerPasswordFile != null) {
+            PASSWD = "#mailerpass#";
+          })
+          (mkIf cfg.mailerUseSendmail {
+            PROTOCOL = "sendmail";
+            SENDMAIL_PATH = "/run/wrappers/bin/sendmail";
+          })
+        ];
 
         metrics = mkIf (cfg.metricsTokenFile != null) {
           TOKEN = "#metricstoken#";
@@ -867,18 +882,18 @@ in
           cfg.repositoryRoot
           cfg.stateDir
           cfg.lfs.contentDir
-        ];
+        ] ++ optional cfg.mailerUseSendmail "/var/lib/postfix/queue/maildrop";
         UMask = "0027";
         # Capabilities
         CapabilityBoundingSet = "";
         # Security
-        NoNewPrivileges = true;
+        NoNewPrivileges = optional (!cfg.mailerUseSendmail) true;
         # Sandboxing
         ProtectSystem = "strict";
         ProtectHome = true;
         PrivateTmp = true;
         PrivateDevices = true;
-        PrivateUsers = true;
+        PrivateUsers = optional (!cfg.mailerUseSendmail) true;
         ProtectHostname = true;
         ProtectClock = true;
         ProtectKernelTunables = true;
@@ -889,7 +904,7 @@ in
           "AF_UNIX"
           "AF_INET"
           "AF_INET6"
-        ];
+        ] ++ optional cfg.mailerUseSendmail "AF_NETLINK";
         RestrictNamespaces = true;
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
@@ -900,9 +915,9 @@ in
         # System Call Filtering
         SystemCallArchitectures = "native";
         SystemCallFilter = [
-          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid"
+          "~@cpu-emulation @debug @keyring @mount @obsolete @setuid"
           "setrlimit"
-        ];
+        ] ++ optional (!cfg.mailerUseSendmail) "~@privileged";
       };
 
       environment = {
@@ -978,6 +993,7 @@ in
       timerConfig.OnCalendar = cfg.dump.interval;
     };
   };
+
   meta.maintainers = with lib.maintainers; [
     ma27
     techknowlogick
