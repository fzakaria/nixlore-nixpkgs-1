From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/automx2: deprecate sleep hack, use sdnotify
Date: Thu, 02 Jan 2025 00:16:42 +0000
Message-ID: <370074.patch.8322ac153ee3@nixpkgs.nixlore.dev>
In-Reply-To: <370074@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074/commits/8322ac153ee325ea14907924ea2d808063abc68b
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eliminate the `sleep` hack before sending a request to `/initdb` by
utilizing systemd's sdnotify which allows a more deterministic and
race-free execution of `ExecStartPost=` processes once the service is
ready.
---
 nixos/modules/services/mail/automx2.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 14a10cf6d94d..39897e87f0d7 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -166,10 +166,7 @@ in
 
     systemd.services.automx2 = {
       after = [ "network.target" ];
-      postStart = ''
-        sleep 3
-        ${lib.getExe pkgs.curl} -X POST --json @${format.generate "automx2.json" cfg.settings} http://127.0.0.1:${toString cfg.port}/initdb/
-      '';
+      postStart = "${lib.getExe pkgs.curl} -X POST --json @${format.generate "automx2.json" cfg.settings} http://127.0.0.1:${toString cfg.port}/initdb/";
       serviceConfig = {
         Environment = [
           "AUTOMX2_CONF=${pkgs.writeText "automx2-conf" ''
@@ -187,6 +184,7 @@ in
         Restart = "always";
         DynamicUser = true;
         User = "automx2";
+        Type = "notify";
       };
       unitConfig = {
         Description = "Service to automatically configure mail clients";
