From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/64] nixos/opendkim: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:06 +0000
Message-ID: <343796.patch.cee50875d9a0@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/cee50875d9a0c7054fd00c50e2197fb62bc0c3c5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opendkim.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index dd29e5035089..53ffbc25d6b3 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -102,9 +102,9 @@ in {
 
     environment.systemPackages = [ pkgs.opendkim ];
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.keyPath}' - ${cfg.user} ${cfg.group} - -"
-    ];
+    systemd.tmpfiles.settings."10-opendkim".${cfg.keyPath}.d = {
+      inherit (cfg) user group;
+    };
 
     systemd.services.opendkim = {
       description = "OpenDKIM signing and verification daemon";
