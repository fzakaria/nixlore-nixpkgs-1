From: "Eli Ribble" <eli@gleipnir.technology>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/onlyoffice: add wopi setting
Date: Tue, 17 Jun 2025 15:55:25 +0000
Message-ID: <417590.patch.9319694d2581@nixpkgs.nixlore.dev>
In-Reply-To: <417590@nixpkgs.nixlore.dev>
References: <417590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417590/commits/9319694d25812fbf490fef499f117d5d96e8e40d
X-GitHub-Login: EliRibble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose setting for enabling WOPI support flag in onlyoffice. It's useful
and previously was hard-coded to disabled.

See https://api.onlyoffice.com/docs/docs-api/more-information/faq/using-wopi/
---
 nixos/modules/services/web-apps/onlyoffice.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 2d0316761ab3..181baceb3c4c 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -97,6 +97,8 @@ in
       default = "amqp://guest:guest@localhost:5672";
       description = "The Rabbitmq in amqp URI style OnlyOffice should connect to.";
     };
+
+    wopi = lib.mkEnableOption "Enable WOPI support";
   };
 
   config = lib.mkIf cfg.enable {
@@ -314,7 +316,8 @@ in
               .services.CoAuthoring.secret.outbox.string = "'"$(cat ${cfg.jwtSecretFile})"'" |
               .services.CoAuthoring.secret.session.string = "'"$(cat ${cfg.jwtSecretFile})"'" |
             ''}
-              .rabbitmq.url = "${cfg.rabbitmqUrl}"
+              .rabbitmq.url = "${cfg.rabbitmqUrl}" |
+              .wopi.enable = "${toString cfg.wopi}"
               ' /run/onlyoffice/config/default.json | sponge /run/onlyoffice/config/default.json
 
             chmod u+w /run/onlyoffice/config/production-linux.json
