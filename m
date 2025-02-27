From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/exim: create spoolDir as home directory
Date: Thu, 27 Feb 2025 19:32:18 +0000
Message-ID: <385624.patch.c32e581b4208@nixpkgs.nixlore.dev>
In-Reply-To: <385624@nixpkgs.nixlore.dev>
References: <385624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385624/commits/c32e581b4208f7844348b17c64ccc95ebf932163
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue causing exim.service to fail starting unless the
spool directory already exists or the exim user is allowed to create
it.

Closes #385522
---
 nixos/modules/services/mail/exim.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
index 77f8bd4b0dca..c0e1bf4e0e89 100644
--- a/nixos/modules/services/mail/exim.nix
+++ b/nixos/modules/services/mail/exim.nix
@@ -105,6 +105,8 @@ in
       description = "Exim mail transfer agent user";
       uid = config.ids.uids.exim;
       group = cfg.group;
+      home = cfg.spoolDir;
+      createHome = true;
     };
 
     users.groups.${cfg.group} = {
@@ -127,12 +129,6 @@ in
         ExecReload = "!${coreutils}/bin/kill -HUP $MAINPID";
         User = cfg.user;
       };
-      preStart = ''
-        if ! test -d ${cfg.spoolDir}; then
-          ${coreutils}/bin/mkdir -p ${cfg.spoolDir}
-          ${coreutils}/bin/chown ${cfg.user}:${cfg.group} ${cfg.spoolDir}
-        fi
-      '';
     };
 
   };
