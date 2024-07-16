From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] tests/odoo: replace db init workaround with services.odoo.autoInit
Date: Tue, 16 Jul 2024 19:57:01 +0000
Message-ID: <327729.patch.c2b4c0e51d84@nixpkgs.nixlore.dev>
In-Reply-To: <327729@nixpkgs.nixlore.dev>
References: <327729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327729/commits/c2b4c0e51d84370db640e331a60888ddaaf13486
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 nixos/tests/odoo.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/odoo.nix b/nixos/tests/odoo.nix
index 45ec7b7d7a6b..d3764cbc9f0b 100644
--- a/nixos/tests/odoo.nix
+++ b/nixos/tests/odoo.nix
@@ -12,20 +12,10 @@ import ./make-test-python.nix ({ pkgs, lib, package ? pkgs.odoo, ...} : {
       services.odoo = {
         enable = true;
         package = package;
+        autoInit = true;
+        autoInitExtraFlags = [ "--without-demo=all" ];
         domain = "localhost";
       };
-
-      # odoo does not automatically initialize its database,
-      # even if passing what _should_ be the equivalent of these options:
-      #  settings = {
-      #    options = {
-      #      database = "odoo";
-      #      init = "base";
-      #    };
-      #  };
-      systemd.services.odoo.preStart = ''
-        HOME=$STATE_DIRECTORY ${package}/bin/odoo -d odoo -i base --stop-after-init --without-demo all
-      '';
     };
   };
 
