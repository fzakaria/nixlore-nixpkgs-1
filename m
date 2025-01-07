From: "fridtjof" <fridtjof@das-labor.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tt-rss: update feed-icons handling
Date: Tue, 07 Jan 2025 11:37:02 +0000
Message-ID: <371761.patch.f5fcdcae0a69@nixpkgs.nixlore.dev>
In-Reply-To: <371761@nixpkgs.nixlore.dev>
References: <371761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371761/commits/f5fcdcae0a691ab16ea329182ee19aaa3547b037
X-GitHub-Login: fridtjof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was changed over to go through the same cache system as everything else in 2022 [1].
Some clients still try to access them the old way, so I've added a compatibility rewrite.

[1] https://community.tt-rss.org/t/favicons-cache-implementation-overhaul/5698
---
 nixos/modules/services/web-apps/tt-rss.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index c937e69b9c76..e8fa85e99caf 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -619,8 +619,10 @@ in
             index = "index.php";
           };
 
-          locations."^~ /feed-icons" = {
-            root = "${cfg.root}";
+          # some clients might still access this old path directly, forward them to the API instead
+          # e.g. https://apps.apple.com/de/app/tiny-reader-rss/id689519762 at version 2.2.0
+          locations."~* /feed-icons/(\\d+)\\.ico" = {
+            return = "301 /public.php?op=feed_icon&id=$1";
           };
 
           locations."~ \\.php$" = {
