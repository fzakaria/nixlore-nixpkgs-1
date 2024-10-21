From: "Yury Shvedov" <yury.shvedov@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yandex-music: fix meta
Date: Mon, 21 Oct 2024 17:09:23 +0000
Message-ID: <350288.patch.64cfcc523864@nixpkgs.nixlore.dev>
In-Reply-To: <350288@nixpkgs.nixlore.dev>
References: <350288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350288/commits/64cfcc523864a351fedf12ec2826ede27e5acc24
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix description according to nixpkgs format.

Reuse version number in changelog field url.

Drop creation of extra info.json file.

Do not save "electron" section of version_info.json file from original
repository.

Use SRI hash for exe file instead of hex. Make update script to convert
from hex to SRI format.

Change-Id: I2c64e3e6a062b3d631998385f7a39b4088437bcb
---
 pkgs/by-name/ya/yandex-music/package.nix |  8 +++----
 pkgs/by-name/ya/yandex-music/update.sh   | 30 +++++++++++++-----------
 2 files changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index 6ee96d54fdd6..c4efb316235f 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -38,8 +38,8 @@ stdenvNoCC.mkDerivation rec {
       ym_info = builtins.fromJSON (builtins.readFile ./ym_info.json);
     in
     fetchurl {
-      url = ym_info.ym.exe_link;
-      sha256 = ym_info.ym.exe_sha256;
+      url = ym_info.exe_link;
+      hash = ym_info.exe_hash;
     };
 
   buildPhase = ''
@@ -77,10 +77,10 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    description = "Yandex Music - Personal recommendations, selections for any occasion and new music";
+    description = "Personal recommendations, selections for any occasion and new music";
     homepage = "https://music.yandex.ru/";
     downloadPage = "https://music.yandex.ru/download/";
-    changelog = "https://github.com/cucumber-sp/yandex-music-linux/releases/tag/v5.13.2";
+    changelog = "https://github.com/cucumber-sp/yandex-music-linux/releases/tag/v${version}";
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ shved ];
diff --git a/pkgs/by-name/ya/yandex-music/update.sh b/pkgs/by-name/ya/yandex-music/update.sh
index 92ebdb8d8a2e..c60b8cdf9a2d 100755
--- a/pkgs/by-name/ya/yandex-music/update.sh
+++ b/pkgs/by-name/ya/yandex-music/update.sh
@@ -11,15 +11,10 @@ RAW="https://raw.githubusercontent.com/$OWNER/$REPO"
 latest_release="$(curl --silent "$URL/releases/latest")"
 latest_tag="$(curl --silent "$URL/tags?per_page=1")"
 commit_hash="$(jq -r '.[0].commit.sha' <<<"$latest_tag")"
-latest_commit="$(curl --silent "$URL/commits/$commit_hash"'')"
-commit_message="$(jq -r '.commit.message' <<<"$latest_commit")"
-
 tag=$(jq -r '.tag_name' <<<"$latest_release")
 # drop 'v' prefix
 version="${tag#v}"
 
-branch=$(jq -r '.target_commitish' <<<"$latest_release")
-
 date=$(jq -r '.created_at' <<<"$latest_release")
 # truncate time
 date=${date%T*}
@@ -30,14 +25,21 @@ update-source-version yandex-music "$version" --ignore-same-hash
 # set yandex-music dir
 dir="pkgs/by-name/ya/yandex-music"
 
-echo -e '{
-  "branch": "'"$branch"'",
-  "commit_hash": "'"$commit_hash"'",
-  "commit_message": "'"$commit_message"'",
-  "date": "'"$date"'",
-  "tag": "'"$tag"'"
-}' >"$dir/info.json" || echo "Please run the script in the root of the Nixpkgs repo"
+# download and save new version of 'exe' file
+ym_info=$(curl --silent "$RAW/$commit_hash/utility/version_info.json" |\
+    jq '.ym')
+
+exe_name="$(jq -r '.exe_name' <<<"$ym_info")"
+exe_link="$(jq -r '.exe_link' <<<"$ym_info")"
+exe_sha256="$(jq -r '.exe_sha256' <<<"$ym_info")"
+exe_hash="$(nix-hash --to-sri --type sha256  "$exe_sha256")"
 
-curl --silent "$RAW/$commit_hash/utility/version_info.json" |\
-        jq . > "$dir/ym_info.json" ||\
+jq '.' > "$dir/ym_info.json" <<- EOJSON ||\
         echo "Please run the script in the root of the Nixpkgs repo"
+{
+    "version": "$version",
+    "exe_name": "$exe_name",
+    "exe_link": "$exe_link",
+    "exe_hash": "$exe_hash"
+}
+EOJSON
