From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mastodon: change users home out of nix store
Date: Sun, 23 Mar 2025 17:01:46 +0000
Message-ID: <392447.patch.a65556688f7c@nixpkgs.nixlore.dev>
In-Reply-To: <392447@nixpkgs.nixlore.dev>
References: <392447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392447/commits/a65556688f7c5c8c597d7a3adf316ad1aca6403a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index f3faf7550d07..f33374f82c91 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -1122,7 +1122,7 @@ in
           (lib.mkIf (cfg.user == "mastodon") {
             mastodon = {
               isSystemUser = true;
-              home = cfg.package;
+              home = "/var/lib/mastodon/";
               inherit (cfg) group;
             };
           })
