From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/53] nixos/services.rspamd: fmt
Date: Tue, 27 Aug 2024 20:59:08 +0000
Message-ID: <337799.patch.9998cac69934@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/9998cac69934ddeebb5ba02ea156cb3b3fb3c804
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/rspamd.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index ead1e135b43f..782a1253b756 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -44,7 +44,8 @@ let
       };
       config.rawEntry =
         let
-          maybeOption = option: lib.optionalString options.${option}.isDefined " ${option}=${config.${option}}";
+          maybeOption =
+            option: lib.optionalString options.${option}.isDefined " ${option}=${config.${option}}";
         in
         if (!(lib.hasPrefix "/" config.socket)) then
           "${config.socket}"
@@ -152,7 +153,9 @@ let
         lib.mkIf (name == "normal" || name == "controller" || name == "fuzzy" || name == "rspamd_proxy")
           {
             type = lib.mkDefault name;
-            includes = lib.mkDefault [ "$CONFDIR/worker-${if name == "rspamd_proxy" then "proxy" else name}.inc" ];
+            includes = lib.mkDefault [
+              "$CONFDIR/worker-${if name == "rspamd_proxy" then "proxy" else name}.inc"
+            ];
             bindSockets =
               let
                 unixSocket = name: {
