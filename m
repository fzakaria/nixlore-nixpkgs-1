From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/activation-script: do less when usrbinenv is null
Date: Sun, 05 May 2024 17:50:24 +0000
Message-ID: <309336.patch.ab995e427a6d@nixpkgs.nixlore.dev>
In-Reply-To: <309336@nixpkgs.nixlore.dev>
References: <309336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309336/commits/ab995e427a6dda7627aa94c72d3b1e2039024476
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `environment.usrbinenv` to null should remove responsibility
from the activation script for managing the existence (or lack thereof)
of /usr/bin/env. This allows for users to manager this path via some
other method.
---
 .../system/activation/activation-script.nix     | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index fc29aa3cb2f7..f5d1ad5ab294 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -239,17 +239,12 @@ in
       "h /var/empty - - - - +i"
     ];
 
-    system.activationScripts.usrbinenv = if config.environment.usrbinenv != null
-      then ''
-        mkdir -p /usr/bin
-        chmod 0755 /usr/bin
-        ln -sfn ${config.environment.usrbinenv} /usr/bin/.env.tmp
-        mv /usr/bin/.env.tmp /usr/bin/env # atomically replace /usr/bin/env
-      ''
-      else ''
-        rm -f /usr/bin/env
-        rmdir --ignore-fail-on-non-empty /usr/bin /usr
-      '';
+    system.activationScripts.usrbinenv = lib.optionalString (config.environment.usrbinenv != null) ''
+      mkdir -p /usr/bin
+      chmod 0755 /usr/bin
+      ln -sfn ${config.environment.usrbinenv} /usr/bin/.env.tmp
+      mv /usr/bin/.env.tmp /usr/bin/env # atomically replace /usr/bin/env
+    '';
 
     system.activationScripts.specialfs =
       ''
