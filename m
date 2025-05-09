From: "ymstnt" <21342713+ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hifile: fix updater script version parsing logic - from now on the latest version is parsed instead of the first AppImage file's version - add --pure flag, dependencies
Date: Fri, 09 May 2025 20:20:35 +0000
Message-ID: <405706.patch.5169b820a383@nixpkgs.nixlore.dev>
In-Reply-To: <405706@nixpkgs.nixlore.dev>
References: <405706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405706/commits/5169b820a38377797490022e5bc9abb91b4ef691
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/update.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/update.sh b/pkgs/by-name/hi/hifile/update.sh
index e65e3cb7f7f6..75a2860aff40 100755
--- a/pkgs/by-name/hi/hifile/update.sh
+++ b/pkgs/by-name/hi/hifile/update.sh
@@ -1,7 +1,11 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl nix-update
+#!nix-shell -I nixpkgs=./. --pure -i bash -p curl cacert git nix nix-update
+
+versionList=$(curl -s "https://www.hifile.app/otherdownloads" | grep -A 10 '<h1>All downloads</h1>' | grep -oP 'HiFile-\K[0-9.]+(?=\.AppImage)')
+
+# Get the latest version by sorting the list of versions
+latestVersion=$(echo "$versionList" | sort -V | tail -n 1)
 
-latestVersion=$(curl -s "https://www.hifile.app/otherdownloads" | grep -A 10 '<h1>All downloads</h1>' | grep -m 1 '<li>.*AppImage.*' | sed -n 's/.*HiFile-\([0-9.]*\)\.AppImage.*/\1/p')
 currentVersion=$(nix-instantiate --eval -E "with import ./. {}; hifile.version" | tr -d '"')
 
 echo "latest  version: $latestVersion"
