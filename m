From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/33] nixos/iodine: fix test under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:22 +0000
Message-ID: <282795.patch.84f6ec629ae6@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/84f6ec629ae6df7dff833f286b5c0cbaa7c42c39
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly have no idea why this was broken. It makes no sense at all,
and I wonder if we have an unrelated race condition this papers over.

(finished: waiting for unit sshd, in 10.23 seconds)
server: waiting for unit iodined
(finished: waiting for unit iodined, in 0.03 seconds)
client: waiting for unit iodine-testClient
client: waiting for the VM to finish booting
client: Guest shell says: b'Spawning backdoor root shell...\n'
client: connected to guest root shell
client: (connecting took 0.00 seconds)
(finished: waiting for the VM to finish booting, in 0.00 seconds)
(finished: waiting for unit iodine-testClient, in 0.04 seconds)
client: must succeed: check_ssh -H 10.53.53.1
client: output: CRITICAL - Socket timeout after 10 seconds
---
 nixos/modules/services/networking/iodine.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/iodine.nix b/nixos/modules/services/networking/iodine.nix
index ea2fa3ac4be4..73c8d3cceaed 100644
--- a/nixos/modules/services/networking/iodine.nix
+++ b/nixos/modules/services/networking/iodine.nix
@@ -130,7 +130,12 @@ in
         createIodineClientService = name: cfg:
           {
             description = "iodine client - ${name}";
-            after = [ "network.target" ];
+
+            # Seems to save bad network state, breaking it if it is started too
+            # early relative to the network.
+            wants = [ "network-online.target" ];
+            after = [ "network-online.target" ];
+
             wantedBy = [ "multi-user.target" ];
             script = "exec ${pkgs.iodine}/bin/iodine -f -u ${iodinedUser} ${cfg.extraConfig} ${optionalString (cfg.passwordFile != "") "< \"${builtins.toString cfg.passwordFile}\""} ${cfg.relay} ${cfg.server}";
             serviceConfig = {
@@ -164,7 +169,12 @@ in
         ) // {
           iodined = mkIf (cfg.server.enable) {
             description = "iodine, ip over dns server daemon";
-            after = [ "network.target" ];
+
+            # Seems to save bad network state, breaking it if it is started too
+            # early relative to the network.
+            wants = [ "network-online.target" ];
+            after = [ "network-online.target" ];
+
             wantedBy = [ "multi-user.target" ];
             script = "exec ${pkgs.iodine}/bin/iodined -f -u ${iodinedUser} ${cfg.server.extraConfig} ${optionalString (cfg.server.passwordFile != "") "< \"${builtins.toString cfg.server.passwordFile}\""} ${cfg.server.ip} ${cfg.server.domain}";
             serviceConfig = {
