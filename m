From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine: fix updateScript
Date: Thu, 22 May 2025 21:50:31 +0000
Message-ID: <409912.patch.72d639391023@nixpkgs.nixlore.dev>
In-Reply-To: <409912@nixpkgs.nixlore.dev>
References: <409912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409912/commits/72d6393910239639d195cff7cf68e29914d1d88d
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there was a recent change that breaks routing to
download directories without a trailing slash.

For example:

> curl -s https://dl.winehq.org/wine/source/10.x
<Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Key>wine/source/10.x</Key><RequestId>AKNHP1J5C1T3RPE7</RequestId><HostId>aRh+/1HwSjshv35lm1saNkVC46nJtYFQmc6a2KxO5ZoKAuOVy4qgf6BE5aNz/UCZ/wa8UxIGlKmnRFFF6NSOQpXRoMttaaHhhsiczYeNfRc=</HostId></Error>

> curl -s https://dl.winehq.org/wine/source/10.x/
<!doctype html>
<html lang="en">
<head>
    <title>WineHQ Downloads: /wine/source/10.x/</title>
    <meta charset="utf-8">
...
---
 pkgs/applications/emulators/wine/update-lib.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/update-lib.sh b/pkgs/applications/emulators/wine/update-lib.sh
index 8be264541579..addcb6d8c91e 100644
--- a/pkgs/applications/emulators/wine/update-lib.sh
+++ b/pkgs/applications/emulators/wine/update-lib.sh
@@ -20,7 +20,7 @@ set_version_and_hash() {
 }
 
 get_latest_wine_version() {
-    list-directory-versions --pname=wine --url="$wine_url_base/source/$1" | grep -v 'diff\|rc\|tar' | sort --reverse --version-sort -u | head -n 1
+    list-directory-versions --pname=wine --url="$wine_url_base/source/$1/" | grep -v 'diff\|rc\|tar' | sort --reverse --version-sort -u | head -n 1
 }
 
 get_latest_lib_version() {
