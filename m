From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/64] nixos/nginx: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:02 +0000
Message-ID: <343796.patch.963d06b0f136@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/963d06b0f136fb6a14e4d85380824467afa7a374
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index a7efd69adac3..96da47152faf 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1373,9 +1373,7 @@ in
     boot.kernelModules = optional (versionAtLeast config.boot.kernelPackages.kernel.version "4.17") "tls";
 
     # do not delete the default temp directories created upon nginx startup
-    systemd.tmpfiles.rules = [
-      "X /tmp/systemd-private-%b-nginx.service-*/tmp/nginx_*"
-    ];
+    systemd.tmpfiles.settings."10-nginx"."/tmp/systemd-private-%b-nginx.service-*/tmp/nginx_*".X = { };
 
     services.logrotate.settings.nginx = mapAttrs (_: mkDefault) {
       files = "/var/log/nginx/*.log";
