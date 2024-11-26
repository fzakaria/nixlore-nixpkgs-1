From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/meilisearch: add to systemPackages
Date: Tue, 26 Nov 2024 07:15:42 +0000
Message-ID: <359206.patch.4f456b4dece7@nixpkgs.nixlore.dev>
In-Reply-To: <359206@nixpkgs.nixlore.dev>
References: <359206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359206/commits/4f456b4dece775dd5f5a5b13885843daf6151386
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/meilisearch.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index 8f0f363efa1e..ed51e67a0da8 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -116,6 +116,10 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+
+    # used to restore dumps
+    environment.systemPackages = [ cfg.package ];
+
     systemd.services.meilisearch = {
       description = "MeiliSearch daemon";
       wantedBy = [ "multi-user.target" ];
