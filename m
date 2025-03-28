From: "Hritwik" <hritwiksinghal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bookstack: 25.02.1: fix lint errors
Date: Fri, 28 Mar 2025 18:39:11 +0000
Message-ID: <394074.patch.68d881c18859@nixpkgs.nixlore.dev>
In-Reply-To: <394074@nixpkgs.nixlore.dev>
References: <394074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394074/commits/68d881c188597b545e5ac9185de41b04bcdbe9ad
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/bookstack/update.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/bookstack/update.sh b/pkgs/servers/web-apps/bookstack/update.sh
index f309444a707c..79e6262613f4 100755
--- a/pkgs/servers/web-apps/bookstack/update.sh
+++ b/pkgs/servers/web-apps/bookstack/update.sh
@@ -23,11 +23,10 @@ fi
 curl -LO "$BOOKSTACK/composer.json"
 curl -LO "$BOOKSTACK/composer.lock"
 
-# this will fix the faulty url of htmldiff in composer.lock. 
+# this will fix the faulty url of htmldiff in composer.lock.
 # If you dont see "https://codeberg.org/api/v1/repos/danb/HtmlDiff/archive/%prettyVersion%.zip" in "ssddanbrown/htmldiff" section of compose.lock AND the build is breaking, try removing below line.
 sed -i 's/%prettyVersion%/main/g' composer.lock
 
-
 composer2nix --name "bookstack" \
   --composition=composition.nix \
   --no-dev
