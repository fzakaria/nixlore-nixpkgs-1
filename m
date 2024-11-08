From: "Artur Faizullin" <artur.faizullin@aimms.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make docker-registry to own its cert and key files
Date: Fri, 08 Nov 2024 12:32:04 +0000
Message-ID: <354468.patch.ea4b198d8585@nixpkgs.nixlore.dev>
In-Reply-To: <354468@nixpkgs.nixlore.dev>
References: <354468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354468/commits/ea4b198d85850306737ff7d70105cd93aaa869d1
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index ecbc087f739f..903afe105008 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -1217,10 +1217,10 @@ in {
         mkdir -p $(dirname ${cfg.registry.certFile})
         openssl req -nodes -newkey rsa:4096 -keyout ${cfg.registry.keyFile} -out /tmp/registry-auth.csr -subj "/CN=${cfg.registry.issuer}"
         openssl x509 -in /tmp/registry-auth.csr -out ${cfg.registry.certFile} -req -signkey ${cfg.registry.keyFile} -days 3650
-        chown ${cfg.user}:${cfg.group} $(dirname ${cfg.registry.keyFile})
-        chown ${cfg.user}:${cfg.group} $(dirname ${cfg.registry.certFile})
-        chown ${cfg.user}:${cfg.group} ${cfg.registry.keyFile}
-        chown ${cfg.user}:${cfg.group} ${cfg.registry.certFile}
+        chown ${config.services.docker-registry.user}:${config.services.docker-registry.group} $(dirname ${cfg.registry.keyFile})
+        chown ${config.services.docker-registry.user}:${config.services.docker-registry.group} $(dirname ${cfg.registry.certFile})
+        chown ${config.services.docker-registry.user}:${config.services.docker-registry.group} ${cfg.registry.keyFile}
+        chown ${config.services.docker-registry.user}:${config.services.docker-registry.group} ${cfg.registry.certFile}
       '';
 
       unitConfig = {
