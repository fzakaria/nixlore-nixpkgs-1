From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/movim: cleanup Nginx option
Date: Tue, 25 Feb 2025 15:04:42 +0000
Message-ID: <385040.patch.0d9a758f7337@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040/commits/0d9a758f733760602644d1500d9c3c7bc3515119
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/movim.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index b7bf740d4637..b8dda419a26e 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -481,21 +481,22 @@ in
         );
         default = null;
         example =
-          lib.literalExpression # nginx
+          lib.literalExpression # nix
             ''
               {
                 serverAliases = [
-                  "pics.''${config.networking.domain}"
+                  "pics.''${config.movim.domain}"
                 ];
                 enableACME = true;
                 forceHttps = true;
               }
             '';
         description = ''
-          With this option, you can customize an nginx virtual host which already has sensible defaults for Movim.
-          Set to `{ }` if you do not need any customization to the virtual host.
-          If enabled, then by default, the {option}`serverName` is `''${domain}`,
-          If this is set to null (the default), no nginx virtualHost will be configured.
+          With this option, you can customize an Nginx virtual host which
+          already has sensible defaults for Movim. Set to `{ }` if you do not
+          need any customization to the virtual host. If enabled, then by
+          default, the {option}`serverName` is `''${domain}`, If this is set to
+          `null` (the default), no Nginx `virtualHost` will be configured.
         '';
       };
 
@@ -657,7 +658,7 @@ in
                     '';
                 };
               };
-              extraConfig = # ngnix
+              extraConfig = # nginx
                 ''
                   index index.php;
                 '';
