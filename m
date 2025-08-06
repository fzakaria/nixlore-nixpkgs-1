From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 20:27:54 +0000
Message-ID: <419337.rc2258219884@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.e2e3860a2033@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.e2e3860a2033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2258219884
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/update.sh b/pkgs/by-name/gn/gn/update.sh

`update-source-version` from `common-updater-scripts` is able to a decent chunk lot of this already.

It's just that because we have `version ?` instead of `version =`, its regex is unhappy.
We can work around this, and I promise it is only slightly cursed :-)
```diff
diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 366358ad2e79..b7c1341c4ce3 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -8,7 +8,12 @@
 
   # Note: Please use the recommended version for Chromium stable, i.e. from
   # <nixpkgs>/pkgs/applications/networking/browsers/chromium/info.json
-  version ? "0-unstable-2025-05-21",
+  version ?
+    # This is a workaround for update-source-version to be able to update this
+    let
+      _version = "0-unstable-2025-05-21";
+    in
+    _version,
   rev ? "ebc8f16ca7b0d36a3e532ee90896f9eb48e5423b",
   hash ? "sha256-9SxC/nXBjr2EYVM3fchgGUxgaf6W3MJziLUO1HvlmSk=",
 }:
```
And the much more noisy patch for `update.sh` because I made a bunch of opinionated changes:
```diff
diff --git a/pkgs/by-name/gn/gn/update.sh b/pkgs/by-name/gn/gn/update.sh
index 4871db804853..692426e8f149 100755
--- a/pkgs/by-name/gn/gn/update.sh
+++ b/pkgs/by-name/gn/gn/update.sh
@@ -1,26 +1,21 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p git jq curl nurl
+#!nix-shell -i bash -p jq curl common-updater-scripts
 
 set -ex
 
-NIXPKGS_PATH=`git rev-parse --show-toplevel`
-SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
+rev=$(
+  curl --location "https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/master/pkgs/applications/networking/browsers/chromium/info.json" \
+  | jq -r ".chromium.deps.gn.rev"
+)
 
-rev=`curl -L https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/master/pkgs/applications/networking/browsers/chromium/info.json | jq -r '.chromium.deps.gn.rev'`
-
-commit_time=`curl "https://gn.googlesource.com/gn/+/$rev?format=json" \
+commit_time=$(
+  curl "https://gn.googlesource.com/gn/+/$rev?format=json" \
   | sed "s/)]}'//" \
   | jq -r ".committer.time" \
-  | awk '{print $2, $3, $5, $4 $6}'`
-
-version="0-unstable-`date -d"$commit_time" -I`"
+  | awk '{print $2, $3, $5, $4 $6}'
+)
 
-escaped_hash=`nurl --hash --expr \
-  "(import $NIXPKGS_PATH {}).gn.override { version = \"$version\"; rev = \"$rev\"; hash = \"\"; }" \
-  | sed -re 's|[+]|\\&|g'`
+commit_date=$(TZ= date --date "$commit_time" --iso-8601)
+version="0-unstable-$commit_date"
 
-sed -Ei \
-  -e "s/(version \? ).*/\1\"$version\",/" \
-  -e "s/(rev \? ).*/\1\"$rev\",/" \
-  -e "s|(hash \? ).*|\1\"$escaped_hash\",|" \
-  $SCRIPT_DIR/package.nix
+update-source-version --rev="$rev" --version-key="_version" "gn" "$version"
```
The important bit is the final line with `update-source-version`.

And for the longer term I can see me trying to add Gitiles support into <https://github.com/Mic92/nix-update/>.
Shouldn't be too hard and would help a bunch of packages.
