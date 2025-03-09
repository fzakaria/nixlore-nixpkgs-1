From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] ideamaker: fix update script
Date: Sun, 09 Mar 2025 15:35:46 +0000
Message-ID: <388453.patch.b8247463bcab@nixpkgs.nixlore.dev>
In-Reply-To: <388453@nixpkgs.nixlore.dev>
References: <388453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388453/commits/b8247463bcabb2015796d4985940a49d19ed06e8
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideamaker/package.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index fd45fede35c1..f875f3f071af 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -190,21 +190,11 @@ stdenv.mkDerivation (finalAttrs: {
       common-updater-scripts
     ];
     text = ''
-      set -eu -o pipefail
-
-      release_page=$(mktemp)
-      curl -s https://www.raise3d.com/download/ideamaker-all-versions/ > "$release_page"
-
-      latest_stable_version=$(
-        sed -nE '/Beta|Alpha/! s/.*Version ([0-9]+\.[0-9]+\.[0-9]+).*/\1/p' "$release_page" | \
-          head -n 1
-      )
-
-      latest_stable_build_number=$(
-        sed -nE "s/.*ideaMaker_$latest_stable_version\.([0-9]+).*/\1/p" "$release_page" | head -n 1
-      )
-
-      update-source-version ideamaker "$latest_stable_version.$latest_stable_build_number"
+      update-source-version ideamaker "$(
+        curl 'https://api.raise3d.com/ideamakerio-v1.1/hq/ofpVersionControl/find' -X 'POST' \
+        | jq -r '.data.release_version.linux_64_deb_url' \
+        | sed -E 's#.*/release/([0-9]+\.[0-9]+\.[0-9]+)/ideaMaker_\1\.([0-9]+).*#\1.\2#'
+      )"
     '';
   });
 
