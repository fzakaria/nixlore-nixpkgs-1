From: "Leon" <99900077+leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pihole-ftl: fix settings.webserver.tls.cert
Date: Tue, 10 Jun 2025 09:43:45 +0000
Message-ID: <415532.patch.8941989f24b5@nixpkgs.nixlore.dev>
In-Reply-To: <415532@nixpkgs.nixlore.dev>
References: <415532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415532/commits/8941989f24b59afbac2ea9949ee625031819d396
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pihole-ftl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index 9920d269a501..bda8ab4fa8c8 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -255,7 +255,7 @@ in
           log.webserver = "${cfg.logDirectory}/webserver.log";
         };
 
-        webserver.tls = "${cfg.stateDirectory}/tls.pem";
+        webserver.tls.cert = "${cfg.stateDirectory}/tls.pem";
       }
 
       (lib.optionalAttrs cfg.useDnsmasqConfig {
