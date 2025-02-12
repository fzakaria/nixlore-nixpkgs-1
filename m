From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] gradle: remove old update script
Date: Wed, 12 Feb 2025 16:06:17 +0000
Message-ID: <381494.patch.332558b415f5@nixpkgs.nixlore.dev>
In-Reply-To: <381494@nixpkgs.nixlore.dev>
References: <381494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381494/commits/332558b415f5157c0e8a6cf79a13e02c1ebf762e
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6082098609b0c9ef65939c5e64523043a69a7947)
---
 .../tools/build-managers/gradle/update.sh     | 55 -------------------
 1 file changed, 55 deletions(-)
 delete mode 100755 pkgs/development/tools/build-managers/gradle/update.sh

diff --git a/pkgs/development/tools/build-managers/gradle/update.sh b/pkgs/development/tools/build-managers/gradle/update.sh
deleted file mode 100755
index 4e247954f028..000000000000
--- a/pkgs/development/tools/build-managers/gradle/update.sh
+++ /dev/null
@@ -1,55 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-prefetch curl jq
-
-# Generates Gradle release specs from GitHub Releases.
-#
-# As of 2021-11, this script has very poor error handling,
-# it is expected to be run by maintainers as one-off job
-# only.
-#
-# NOTE: The earliest Gradle release that has a
-# corresponding entry as GitHub Release is 6.8-rc-1.
-
-for v in $(curl -s "https://api.github.com/repos/gradle/gradle/releases" | jq -r '.[].tag_name' | sort -n -r)
-do
-    # Tag names and download filenames are not the same,
-    # we modify the tag name slightly to translate it
-    # to the naming scheme of download filenames.
-    # This translation assumes a tag naming scheme.
-    # As of 2021-11 it works from 6.8-rc-1 to 7.3-rc-3.
-
-    # Remove first letter (assumed to be "v").
-    v=${v:1}
-
-    # To lower case.
-    v=${v,,}
-
-    # Add dash after "rc".
-    v=${v/-rc/-rc-}
-
-    # Remove trailing ".0"
-    v=${v%.0}
-
-    # Remove trailing ".0" for release candidates.
-    v=${v/.0-rc/-rc}
-
-    f="gradle-${v}-spec.nix"
-
-    if [[ -n "$1" && "$1" != "$v" ]]
-    then
-        echo "$v SKIP (nomatch)"
-        continue
-    elif [ "$1" == "" ] && [ -f "$f" ]
-    then
-        echo "$v SKIP (exists)"
-        continue
-    fi
-
-    url="https://services.gradle.org/distributions/gradle-${v}-bin.zip"
-    read -d "\n" gradle_hash gradle_path < <(nix-prefetch-url --print-path $url)
-    gradle_hash=$(nix-hash --to-sri --type sha256 "$gradle_hash")
-
-    echo -e "{\\n  version = \"$v\";\\n  sha256 = \"$gradle_hash\";\\n}" > $f
-
-    echo "$v DONE"
-done
