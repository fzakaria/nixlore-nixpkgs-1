From: "Danilo Bargen" <mail@dbrgn.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/deluge: add option for web listening interface
Date: Sun, 13 Apr 2025 20:09:14 +0000
Message-ID: <398438.patch.c2bf79c9cb14@nixpkgs.nixlore.dev>
In-Reply-To: <398438@nixpkgs.nixlore.dev>
References: <398438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398438/commits/c2bf79c9cb1481e5dc62342f315861a68e775e6c
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/deluge.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
index de35f4919503..93bfbc4127c3 100644
--- a/nixos/modules/services/torrent/deluge.nix
+++ b/nixos/modules/services/torrent/deluge.nix
@@ -166,11 +166,19 @@ in
       deluge.web = {
         enable = lib.mkEnableOption "Deluge Web daemon";
 
+        interface = lib.mkOption {
+          type = lib.types.str;
+          default = "0.0.0.0";
+          description = ''
+            IP address for Deluge web server to listen on.
+          '';
+        };
+
         port = lib.mkOption {
           type = lib.types.port;
           default = 8112;
           description = ''
-            Deluge web UI port.
+            Port for Deluge web server to listen on.
           '';
         };
 
@@ -267,6 +275,7 @@ in
           ${cfg.package}/bin/deluge-web \
             ${lib.optionalString (!isDeluge1) "--do-not-daemonize"} \
             --config ${configDir} \
+            --interface ${cfg.web.interface} \
             --port ${toString cfg.web.port}
         '';
         User = cfg.user;
