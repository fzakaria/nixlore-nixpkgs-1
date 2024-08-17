From: "ettom" <36895504+ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapserver: add nss-lookup.target dependency
Date: Sat, 17 Aug 2024 17:21:07 +0000
Message-ID: <335426.patch.6c9946e60a1c@nixpkgs.nixlore.dev>
In-Reply-To: <335426@nixpkgs.nixlore.dev>
References: <335426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335426/commits/6c9946e60a1cf6fe5cb93decb8ab19a4813e3c45
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/snapserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
index e624dacf34bf..7f781ee44e36 100644
--- a/nixos/modules/services/audio/snapserver.nix
+++ b/nixos/modules/services/audio/snapserver.nix
@@ -281,7 +281,7 @@ in {
       '') cfg.streams);
 
     systemd.services.snapserver = {
-      after = [ "network.target" ];
+      after = [ "network.target" "nss-lookup.target" ];
       description = "Snapserver";
       wantedBy = [ "multi-user.target" ];
       before = [ "mpd.service" "mopidy.service" ];
