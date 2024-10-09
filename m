From: "ngerstle" <ngerstle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/victoriametrics: add storageLocation setting
Date: Wed, 09 Oct 2024 20:54:06 +0000
Message-ID: <347597.patch.1e8a6fc99cb2@nixpkgs.nixlore.dev>
In-Reply-To: <347597@nixpkgs.nixlore.dev>
References: <347597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347597/commits/1e8a6fc99cb242ab724538316692ff609fbaf31d
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Storing data in locations other than /var/lib/victoriametrics may be
needed at times- retain the current default, but lift it as an option.
---
 nixos/modules/services/databases/victoriametrics.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
index 923163a8049e..4afef197847a 100644
--- a/nixos/modules/services/databases/victoriametrics.nix
+++ b/nixos/modules/services/databases/victoriametrics.nix
@@ -11,6 +11,13 @@ let cfg = config.services.victoriametrics; in
         The listen address for the http interface.
       '';
     };
+    storageLocation = mkOption {
+      default = "/var/lib/victoriametrics";
+      type = types.path;
+      description = ''
+        The location for persistent data storage.
+      '';
+    };
     retentionPeriod = mkOption {
       type = types.int;
       default = 1;
@@ -41,7 +48,7 @@ let cfg = config.services.victoriametrics; in
         DynamicUser = true;
         ExecStart = ''
           ${cfg.package}/bin/victoria-metrics \
-              -storageDataPath=/var/lib/victoriametrics \
+              -storageDataPath=${cfg.storageLocation} \
               -httpListenAddr ${cfg.listenAddress} \
               -retentionPeriod ${toString cfg.retentionPeriod} \
               ${lib.escapeShellArgs cfg.extraOptions}
