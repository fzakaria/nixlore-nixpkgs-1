From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/jitsi-meet: add hack to update muc options
Date: Thu, 21 Mar 2024 19:48:12 +0000
Message-ID: <297809.patch.812c2fcf47f9@nixpkgs.nixlore.dev>
In-Reply-To: <297809@nixpkgs.nixlore.dev>
References: <297809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297809/commits/812c2fcf47f9dada187101b9e92b3631f3296377
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/jitsi-meet.nix  | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index c4505534d635..9ba382e8f18e 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -189,6 +189,19 @@ in
     };
 
     secureDomain.enable = mkEnableOption (lib.mdDoc "Authenticated room creation");
+
+    updateMucs = mkOption {
+      type = with types; attrsOf anything;
+      default = { };
+      description = "This is a very hacky work around setting and only added because prosody muc is a list.";
+      example = {
+        "conference.jitsi.example.com".extraModules = [
+          "lobby_autostart"
+          "muc_mam"
+          "vcard_muc"
+        ];
+      };
+    };
   };
 
   config = mkIf cfg.enable {
@@ -205,7 +218,16 @@ in
         tls = mkDefault true;
         websocket = mkDefault true;
       };
-      muc = [
+      # the piece of code bellow looks at the domain name of the attrs in the list and updates the attrs if the domain name matches.
+      # this is done to allow adding/overriding settings in a convenient way
+      muc = lib.flatten (builtins.map (muc:
+        let
+          result = lib.mapAttrsToList (
+            n: v: if muc.domain == n then (lib.recursiveUpdate muc v) else null
+          ) cfg.updateMucs;
+        in
+        if result == [ null ] then muc else result
+      ) [
         {
           domain = "conference.${cfg.hostName}";
           name = "Jitsi Meet MUC";
@@ -249,7 +271,7 @@ in
             storage = "memory"
           '';
         }
-      ];
+      ]);
       extraModules = [
         "pubsub"
         "smacks"
