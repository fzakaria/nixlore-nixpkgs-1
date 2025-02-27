From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/exim: create spoolDir via systemd-tmpfiles
Date: Thu, 27 Feb 2025 19:32:03 +0000
Message-ID: <385623.patch.4f21ac3e6263@nixpkgs.nixlore.dev>
In-Reply-To: <385623@nixpkgs.nixlore.dev>
References: <385623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385623/commits/4f21ac3e6263f74469a6bc768150ca19add68df2
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue causing exim.service to fail starting unless the
spool directory already exists or the exim user is allowed to create
it.

Closes #385522
---
 nixos/modules/services/mail/exim.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
index 77f8bd4b0dca..6a9b1b656788 100644
--- a/nixos/modules/services/mail/exim.nix
+++ b/nixos/modules/services/mail/exim.nix
@@ -127,12 +127,18 @@ in
         ExecReload = "!${coreutils}/bin/kill -HUP $MAINPID";
         User = cfg.user;
       };
-      preStart = ''
-        if ! test -d ${cfg.spoolDir}; then
-          ${coreutils}/bin/mkdir -p ${cfg.spoolDir}
-          ${coreutils}/bin/chown ${cfg.user}:${cfg.group} ${cfg.spoolDir}
-        fi
-      '';
+    };
+
+    systemd.tmpfiles.settings = {
+      exim = {
+        ${cfg.spoolDir} = {
+          d = {
+            mode = "0700";
+            user = cfg.user;
+            group = cfg.group;
+          };
+        };
+      };
     };
 
   };
