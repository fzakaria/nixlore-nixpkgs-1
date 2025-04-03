From: "cortsf" <cortsf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inv-sig-helper: 0-unstable-2025-03-27 -> 0-unstable-2025-04-03
Date: Thu, 03 Apr 2025 18:43:45 +0000
Message-ID: <395818.c2776638202@nixpkgs.nixlore.dev>
In-Reply-To: <395818@nixpkgs.nixlore.dev>
References: <395818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395818#issuecomment-2776638202
X-GitHub-Login: cortsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just made a script to update this package:
``` bash
#!/usr/bin/env bash
# USAGE: ./update.sh <commit>

[[ "$#" != "1" ]] && { echo "Wrong arguments. Use: './update.sh <commit>'"; exit 1; }

cd "$(git rev-parse --show-toplevel)" || return

package_file=./pkgs/by-name/in/inv-sig-helper/package.nix

old_version=$(cat $package_file | grep "^ *version" | cut -d'"' -f 2)
new_version="0-unstable-$(date '+%Y-%m-%d')"

old_rev="$(cat ./pkgs/by-name/in/inv-sig-helper/package.nix | grep "^ *rev" | cut -d'"' -f 2)"
new_rev="$1"

old_hash="$(cat ./pkgs/by-name/in/inv-sig-helper/package.nix | grep "^ *hash" | cut -d'"' -f 2)"
new_hash=$(nix-prefetch-git --quiet "git@github.com:iv-org/inv_sig_helper" "$1" | grep "^ *\"hash\"" | cut -d'"' -f 4)

echo "old_version: $old_version"
echo "new_version: $new_version"
echo "old_rev: $old_rev"
echo "new_rev: $new_rev"
echo "old_hash: $old_hash"
echo "new_hash: $new_hash"
echo ""

read -p "Replace and commit? (yes/no) " yn

case $yn in
    y|yes )
	sed -i "s/^ *version.*$/  version \= \"$new_version\";/" $package_file
	sed -i "s/^ *rev.*$/    rev \= \"$new_rev\";/" $package_file
	sed -i "s|^ *hash.*$|    hash \= \"$new_hash\";|" $package_file
	git commit -a -m "inv-sig-helper: $old_version -> $new_version"
	git diff HEAD~1
	;;
    n|no )
	echo "No changes have been made. Exiting.."; exit
	;;
    * )
	echo "Invalid response";
	exit 1
	;;
esac


```
