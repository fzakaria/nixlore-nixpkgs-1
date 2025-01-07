From: "fridtjof" <fridtjof@das-labor.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tt-rss: update feed-icons directory path
Date: Tue, 07 Jan 2025 11:37:04 +0000
Message-ID: <371761.patch.1d27d0ae3819@nixpkgs.nixlore.dev>
In-Reply-To: <371761@nixpkgs.nixlore.dev>
References: <371761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371761/commits/1d27d0ae3819533ce6bb625d0b2f5b5588585639
X-GitHub-Login: fridtjof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/tt-rss.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index f18ce78128c8..17da98369c09 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -40,6 +40,8 @@ let
 
         putenv('TTRSS_LOCK_DIRECTORY=${cfg.root}/lock');
         putenv('TTRSS_CACHE_DIR=${cfg.root}/cache');
+        # TODO: this is deprecated and can be removed once the TT-RSS package is bumped to >= 2025-05-22
+        # conversely, this might have some complications regarding upgrades?
         putenv('TTRSS_ICONS_DIR=${cfg.root}/feed-icons');
         putenv('TTRSS_SELF_URL_PATH=${cfg.selfUrlPath}');
 
@@ -642,6 +644,8 @@ in
       "d '${cfg.root}/cache/upload' 0755 ${cfg.user} tt_rss - -"
       "d '${cfg.root}/cache/images' 0755 ${cfg.user} tt_rss - -"
       "d '${cfg.root}/cache/export' 0755 ${cfg.user} tt_rss - -"
+      "d '${cfg.root}/cache/feed-icons' 0755 ${cfg.user} tt_rss - -"
+      # deprecated path, but still needed so tt-rss can migrate old icons to the new directory
       "d '${cfg.root}/feed-icons' 0755 ${cfg.user} tt_rss - -"
       "L+ '${cfg.root}/www' - - - - ${servedRoot}"
     ];
