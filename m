From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages_latest.prl-tools: fix regex used in updater script to comply with latest webpage
Date: Fri, 11 Oct 2024 05:26:31 +0000
Message-ID: <347841.patch.ed0f0dded59b@nixpkgs.nixlore.dev>
In-Reply-To: <347841@nixpkgs.nixlore.dev>
References: <347841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347841/commits/ed0f0dded59b0c1aa952c431499e9fa88681aa50
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/prl-tools/update.sh | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)
 mode change 100644 => 100755 pkgs/os-specific/linux/prl-tools/update.sh

diff --git a/pkgs/os-specific/linux/prl-tools/update.sh b/pkgs/os-specific/linux/prl-tools/update.sh
old mode 100644
new mode 100755
index 58b7c14c47fb..fad989127aed
--- a/pkgs/os-specific/linux/prl-tools/update.sh
+++ b/pkgs/os-specific/linux/prl-tools/update.sh
@@ -12,13 +12,12 @@ kb_url="https://kb.parallels.com/en/130212"
 content="$(curl -s "$kb_url")"
 
 # Match latest version from Parallels knowledge base
-regex='<meta property="og:description" content="[^"]*Parallels Desktop ([0-9]+) for Mac ([0-9]+\.[0-9]+\.[0-9+]) \(([0-9]+)\)[^"]*" />'
+regex='<meta property="og:description" content="[^"]*Parallels Desktop[\ 0-9]*for Mac ([0-9]+\.[0-9]+\.[0-9+]) \(([0-9]+)\)[^"]*" />'
 if [[ $content =~ $regex ]]; then
-    major_version="${BASH_REMATCH[1]}"
-    version="${BASH_REMATCH[2]}-${BASH_REMATCH[3]}"
-    echo "Found latest version: $version, major version: $major_version"
+    version="${BASH_REMATCH[1]}-${BASH_REMATCH[2]}"
+    echo "Found latest version: $version"
 else
-    echo "Failed to extract version from $kb_url"
+    echo "Failed to extract version from $kb_url" >&2
     exit 1
 fi
 
@@ -30,10 +29,11 @@ if [[ "$old_version" > "$version" || "$old_version" == "$version" ]]; then
 fi
 
 # Update version and hash
+major_version=$(echo $version | cut -d. -f1)
 dmg_url="https://download.parallels.com/desktop/v${major_version}/${version}/ParallelsDesktop-${version}.dmg"
 sha256="$(nix store prefetch-file $dmg_url --json | jq -r '.hash')"
-sed -i -e "s/version = \"$old_version\"/version = \"$version\"/" \
-    -e "s/hash = \"sha256-.*\"/hash = \"$sha256\"/" "$path"
+sed -i -e "s,version = \"$old_version\",version = \"$version\"," \
+    -e "s,hash = \"sha256-.*\",hash = \"$sha256\"," "$path"
 
 git commit -qm "linuxPackages_latest.prl-tools: $old_version -> $version" "$path"
 echo "Updated linuxPackages_latest.prl-tools $old_version -> $version"
