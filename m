From: "Benedikt Hiemer" <ben.email@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/journald-gateway: introduce new parameter 'address' to specify address to listen to
Date: Sat, 20 Jul 2024 13:17:28 +0000
Message-ID: <328660.patch.2a7ba031e83c@nixpkgs.nixlore.dev>
In-Reply-To: <328660@nixpkgs.nixlore.dev>
References: <328660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328660/commits/2a7ba031e83cb119dfe536cd104b462ee471feb9
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/systemd/journald-gateway.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald-gateway.nix b/nixos/modules/system/boot/systemd/journald-gateway.nix
index 1bcb3f400c61..9af5e49ea097 100644
--- a/nixos/modules/system/boot/systemd/journald-gateway.nix
+++ b/nixos/modules/system/boot/systemd/journald-gateway.nix
@@ -13,6 +13,14 @@ in
   options.services.journald.gateway = {
     enable = lib.mkEnableOption "the HTTP gateway to the journal";
 
+    address = lib.mkOption {
+      default = "[::]";
+      type = lib.types.str;
+      description = ''
+        The address to listen to.
+      '';
+    };
+
     port = lib.mkOption {
       default = 19531;
       type = lib.types.port;
@@ -126,9 +134,9 @@ in
     systemd.sockets.systemd-journal-gatewayd = {
       wantedBy = [ "sockets.target" ];
       listenStreams = [
-        # Clear the default port
+        # Clear the default address and port
         ""
-        (toString cfg.port)
+        "${cfg.address}:${toString cfg.port}"
       ];
     };
   };
