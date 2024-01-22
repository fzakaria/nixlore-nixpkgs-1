From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/33] nixos/chisel-server: fix service dependencies
Date: Mon, 22 Jan 2024 05:30:39 +0000
Message-ID: <282795.patch.e2db5a42e87f@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/e2db5a42e87f187c81ba860ec2c8033b3ddb4c2d
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a server offering network access to others. Maybe it needs a
network to bootstrap itself, idk. But it's not needed to bring the
machine online.
---
 nixos/modules/services/networking/chisel-server.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/chisel-server.nix b/nixos/modules/services/networking/chisel-server.nix
index 134c71430cd0..7f93f4a8487b 100644
--- a/nixos/modules/services/networking/chisel-server.nix
+++ b/nixos/modules/services/networking/chisel-server.nix
@@ -53,7 +53,11 @@ in {
   config = mkIf cfg.enable {
     systemd.services.chisel-server = {
       description = "Chisel Tunnel Server";
-      wantedBy = [ "network-online.target" ];
+
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+
+      after = [ "network-online.target" ];
 
       serviceConfig = {
         ExecStart = "${pkgs.chisel}/bin/chisel server " + concatStringsSep " " (
