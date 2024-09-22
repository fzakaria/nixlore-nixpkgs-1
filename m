From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/64] nixos/graylog: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:39 +0000
Message-ID: <343796.patch.4c7e17595ac2@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/4c7e17595ac234c4604e7c763b0b240da0c53623
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/graylog.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
index ff1860e99a75..ecc68626c91e 100644
--- a/nixos/modules/services/logging/graylog.nix
+++ b/nixos/modules/services/logging/graylog.nix
@@ -138,9 +138,9 @@ in
     };
     users.groups = lib.mkIf (cfg.user == "graylog") { graylog = {}; };
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.messageJournalDir}' - ${cfg.user} - - -"
-    ];
+    systemd.tmpfiles.settings."10-graylog".${cfg.messageJournalDir}.d = {
+      inherit (cfg) user;
+    };
 
     systemd.services.graylog = {
       description = "Graylog Server";
