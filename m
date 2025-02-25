From: "Bruce Toll" <4109762+tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] services/journald: do not create systemd-journald-audit.socket in container
Date: Tue, 25 Feb 2025 01:42:43 +0000
Message-ID: <384924.patch.d666e0781650@nixpkgs.nixlore.dev>
In-Reply-To: <384924@nixpkgs.nixlore.dev>
References: <384924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384924/commits/d666e078165015140499f2e02a5a85c4be6ac0ec
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a regression introduced in https://github.com/NixOS/nixpkgs/pull/379629.

Do not add wantedBy for systemd-journald-audit in a container as it
causes a unit to be created that gets flagged as having a bad setting:

    $ systemctl status systemd-journald-audit.socket
    o systemd-journald-audit.socket
         Loaded: bad-setting (Reason: Unit systemd-journald-audit.socket has a bad unit file setting.)
         Active: inactive (dead)

It also logs spurious messages to the journal of the form:

     systemd[1]: systemd-journald-audit.socket: Unit has no Listen setting (ListenStream=, ListenDatagram=, ListenFIFO=, ...). Refusing.
     systemd[1]: systemd-journald-audit.socket: Cannot add dependency job, ignoring: Unit systemd-journald-audit.socket has a bad unit file setting.
---
 .../modules/system/boot/systemd/journald.nix  | 106 +++++++++---------
 1 file changed, 55 insertions(+), 51 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index 97b72a6c97f5..06723def223d 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -116,57 +116,61 @@ in
     };
   };
 
-  config = {
-    systemd.additionalUpstreamSystemUnits =
-      [
-        "systemd-journald.socket"
-        "systemd-journald@.socket"
-        "systemd-journald-varlink@.socket"
-        "systemd-journald.service"
-        "systemd-journald@.service"
-        "systemd-journal-flush.service"
-        "systemd-journal-catalog-update.service"
-        "systemd-journald-sync@.service"
-      ]
-      ++ (lib.optional (!config.boot.isContainer) "systemd-journald-audit.socket")
-      ++ [
-        "systemd-journald-dev-log.socket"
-        "syslog.socket"
+  config = lib.mkMerge [
+    {
+      systemd.additionalUpstreamSystemUnits =
+        [
+          "systemd-journald.socket"
+          "systemd-journald@.socket"
+          "systemd-journald-varlink@.socket"
+          "systemd-journald.service"
+          "systemd-journald@.service"
+          "systemd-journal-flush.service"
+          "systemd-journal-catalog-update.service"
+          "systemd-journald-sync@.service"
+        ]
+        ++ (lib.optional (!config.boot.isContainer) "systemd-journald-audit.socket")
+        ++ [
+          "systemd-journald-dev-log.socket"
+          "syslog.socket"
+        ];
+
+      environment.etc = {
+        "systemd/journald.conf".text = ''
+          [Journal]
+          Storage=${cfg.storage}
+          RateLimitInterval=${cfg.rateLimitInterval}
+          RateLimitBurst=${toString cfg.rateLimitBurst}
+          ${lib.optionalString (cfg.console != "") ''
+            ForwardToConsole=yes
+            TTYPath=${cfg.console}
+          ''}
+          ${lib.optionalString (cfg.forwardToSyslog) ''
+            ForwardToSyslog=yes
+          ''}
+          Audit=${utils.systemdUtils.lib.toOption cfg.audit}
+          ${cfg.extraConfig}
+        '';
+      };
+
+      users.groups.systemd-journal.gid = config.ids.gids.systemd-journal;
+
+      systemd.services.systemd-journal-flush.restartIfChanged = false;
+      systemd.services.systemd-journald.restartTriggers = [
+        config.environment.etc."systemd/journald.conf".source
       ];
+      systemd.services.systemd-journald.stopIfChanged = false;
+      systemd.services."systemd-journald@".restartTriggers = [
+        config.environment.etc."systemd/journald.conf".source
+      ];
+      systemd.services."systemd-journald@".stopIfChanged = false;
+    }
 
-    systemd.sockets.systemd-journald-audit.wantedBy = [
-      "systemd-journald.service"
-      "sockets.target"
-    ];
-
-    environment.etc = {
-      "systemd/journald.conf".text = ''
-        [Journal]
-        Storage=${cfg.storage}
-        RateLimitInterval=${cfg.rateLimitInterval}
-        RateLimitBurst=${toString cfg.rateLimitBurst}
-        ${lib.optionalString (cfg.console != "") ''
-          ForwardToConsole=yes
-          TTYPath=${cfg.console}
-        ''}
-        ${lib.optionalString (cfg.forwardToSyslog) ''
-          ForwardToSyslog=yes
-        ''}
-        Audit=${utils.systemdUtils.lib.toOption cfg.audit}
-        ${cfg.extraConfig}
-      '';
-    };
-
-    users.groups.systemd-journal.gid = config.ids.gids.systemd-journal;
-
-    systemd.services.systemd-journal-flush.restartIfChanged = false;
-    systemd.services.systemd-journald.restartTriggers = [
-      config.environment.etc."systemd/journald.conf".source
-    ];
-    systemd.services.systemd-journald.stopIfChanged = false;
-    systemd.services."systemd-journald@".restartTriggers = [
-      config.environment.etc."systemd/journald.conf".source
-    ];
-    systemd.services."systemd-journald@".stopIfChanged = false;
-  };
+    (lib.mkIf (!config.boot.isContainer) {
+      systemd.sockets.systemd-journald-audit.wantedBy = [
+        "systemd-journald.service"
+        "sockets.target"
+      ];
+    })
+  ];
 }
