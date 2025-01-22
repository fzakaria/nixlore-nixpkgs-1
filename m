From: "Alexis Destrez" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nats: fix config validation to avoid check at build time
Date: Wed, 22 Jan 2025 17:33:46 +0000
Message-ID: <375886.patch.358180a43839@nixpkgs.nixlore.dev>
In-Reply-To: <375886@nixpkgs.nixlore.dev>
References: <375886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375886/commits/358180a43839dbb3b938e677d59f40ab2f66dc16
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nats.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
index 0ab9d9f015c2..854a5a96593a 100644
--- a/nixos/modules/services/networking/nats.nix
+++ b/nixos/modules/services/networking/nats.nix
@@ -14,17 +14,6 @@ let
   format = pkgs.formats.json { };
 
   configFile = format.generate "nats.conf" cfg.settings;
-
-  validateConfig =
-    file:
-    pkgs.runCommand "validate-nats-conf"
-      {
-        nativeBuildInputs = [ pkgs.nats-server ];
-      }
-      ''
-        nats-server --config "${configFile}" -t
-        ln -s "${configFile}" "$out"
-      '';
 in
 {
 
@@ -120,7 +109,9 @@ in
         })
         {
           Type = "simple";
-          ExecStart = "${pkgs.nats-server}/bin/nats-server -c ${validateConfig configFile}";
+
+          ExecStartPre = "${pkgs.nats-server}/bin/nats-server -c ${configFile} -t";
+          ExecStart = "${pkgs.nats-server}/bin/nats-server -c ${configFile}";
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
           ExecStop = "${pkgs.coreutils}/bin/kill -SIGINT $MAINPID";
           Restart = "on-failure";
