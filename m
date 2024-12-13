From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] remove lib.mddoc
Date: Fri, 13 Dec 2024 22:03:24 +0000
Message-ID: <365038.patch.58984ac129f4@nixpkgs.nixlore.dev>
In-Reply-To: <365038@nixpkgs.nixlore.dev>
References: <365038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365038/commits/58984ac129f4daaa9ddca942f6cc3ff0d26f04b0
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nostr-rs-relay.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/nostr-rs-relay.nix b/nixos/modules/services/web-apps/nostr-rs-relay.nix
index a4234eaad191..75ed75cb96fd 100644
--- a/nixos/modules/services/web-apps/nostr-rs-relay.nix
+++ b/nixos/modules/services/web-apps/nostr-rs-relay.nix
@@ -28,23 +28,19 @@ in
     port = lib.mkOption {
       default = 12849;
       type = lib.types.port;
-      description = ''
-        Listen on this port.
-      '';
+      description = "Listen on this port.";
     };
 
     dataDir = lib.mkOption {
       type = lib.types.path;
       default = "/var/lib/nostr-rs-relay";
-      description = lib.mdDoc "Directory for SQLite files.";
+      description = "Directory for SQLite files.";
     };
 
     settings = lib.mkOption {
       inherit (settingsFormat) type;
       default = { };
-      description = lib.mdDoc ''
-        See https://git.sr.ht/~gheartsfield/nostr-rs-relay/#configuration for documentation.
-      '';
+      description = "See https://git.sr.ht/~gheartsfield/nostr-rs-relay/#configuration for documentation.";
     };
   };
 
