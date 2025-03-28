From: "Hritwik" <hritwiksinghal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bookstack: fix php deps not found for htmlDiff
Date: Fri, 28 Mar 2025 18:39:09 +0000
Message-ID: <394074.patch.ec807a6e4207@nixpkgs.nixlore.dev>
In-Reply-To: <394074@nixpkgs.nixlore.dev>
References: <394074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394074/commits/ec807a6e4207301c030796dc2e8abe6b19790d86
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/bookstack/update.sh | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/web-apps/bookstack/update.sh b/pkgs/servers/web-apps/bookstack/update.sh
index f8db51edf745..f309444a707c 100755
--- a/pkgs/servers/web-apps/bookstack/update.sh
+++ b/pkgs/servers/web-apps/bookstack/update.sh
@@ -1,6 +1,8 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p nix curl jq nix-update
 
+set -x
+
 # check if composer2nix is installed
 if ! command -v composer2nix &> /dev/null; then
   echo "Please install composer2nix (https://github.com/svanderburg/composer2nix) to run this script."
@@ -21,6 +23,11 @@ fi
 curl -LO "$BOOKSTACK/composer.json"
 curl -LO "$BOOKSTACK/composer.lock"
 
+# this will fix the faulty url of htmldiff in composer.lock. 
+# If you dont see "https://codeberg.org/api/v1/repos/danb/HtmlDiff/archive/%prettyVersion%.zip" in "ssddanbrown/htmldiff" section of compose.lock AND the build is breaking, try removing below line.
+sed -i 's/%prettyVersion%/main/g' composer.lock
+
+
 composer2nix --name "bookstack" \
   --composition=composition.nix \
   --no-dev
