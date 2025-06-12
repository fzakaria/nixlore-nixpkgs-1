From: "lschuetze" <lschuetze@mpi-sws.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sabnzbd: remove hardcoded uid and gid
Date: Thu, 12 Jun 2025 14:41:54 +0000
Message-ID: <416165.patch.938def762c07@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165/commits/938def762c07c55484413ff35fcabf5f981b8a22
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                            | 4 ++--
 nixos/modules/services/networking/sabnzbd/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index b50d7c7a50c8..2076e782e094 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -84,7 +84,7 @@ in
       tor = 35;
       cups = 36;
       foldingathome = 37;
-      sabnzbd = 38;
+      #sabnzbd = 38; # dropped in 25.11
       #kdm = 39; # dropped in 17.03
       #ghostone = 40; # dropped in 18.03
       git = 41;
@@ -570,7 +570,7 @@ in
       lambdabot = 191;
       asterisk = 192;
       plex = 193;
-      sabnzbd = 194;
+      #sabnzbd = 194; # dropped in 25.11
       #grafana = 196; #unused
       #skydns = 197; #unused
       # ripple-rest = 198; # unused, removed 2017-08-12
diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index 346dc95bc254..3f94eebfc9d9 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -57,14 +57,14 @@ in
   config = mkIf cfg.enable {
     users.users = mkIf (cfg.user == "sabnzbd") {
       sabnzbd = {
-        uid = config.ids.uids.sabnzbd;
+        isSystemUser = true;
         group = cfg.group;
         description = "sabnzbd user";
       };
     };
 
     users.groups = mkIf (cfg.group == "sabnzbd") {
-      sabnzbd.gid = config.ids.gids.sabnzbd;
+      sabnzbd = { };
     };
 
     systemd.services.sabnzbd = {
