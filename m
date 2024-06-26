From: "Evyatar Stalinsky" <evyatar@stalinsky.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/mpd: Remove redundant pkgs.lib
Date: Wed, 26 Jun 2024 22:44:53 +0000
Message-ID: <322766.patch.20fa7055fa3a@nixpkgs.nixlore.dev>
In-Reply-To: <322766@nixpkgs.nixlore.dev>
References: <322766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322766/commits/20fa7055fa3aaf6b045d0fed2645d425b91a0728
X-GitHub-Login: evyatark2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index f64dc2d40a0a..7487586546cc 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -39,7 +39,7 @@ let
 
         music_directory     "${cfg.musicDirectory}"
         playlist_directory  "${cfg.playlistDirectory}"
-        ${lib.optionalString (cfg.dbFile != null) ''
+        ${optionalString (cfg.dbFile != null) ''
           db_file             "${cfg.dbFile}"
         ''}
         state_file          "${cfg.dataDir}/state"
@@ -263,7 +263,7 @@ in {
       wantedBy = [ "sockets.target" ];
       listenStreams = [
         ""  # Note: this is needed to override the upstream unit
-        (if pkgs.lib.hasPrefix "/" cfg.network.listenAddress
+        (if hasPrefix "/" cfg.network.listenAddress
           then cfg.network.listenAddress
           else "${optionalString (cfg.network.listenAddress != "any") "${cfg.network.listenAddress}:"}${toString cfg.network.port}")
       ];
