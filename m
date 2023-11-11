From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] give $rev a more descriptive name
Date: Sat, 11 Nov 2023 23:52:02 +0000
Message-ID: <266937.patch.81cb1011bd3f@nixpkgs.nixlore.dev>
In-Reply-To: <266937@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937/commits/81cb1011bd3f10b4a7efe7b8c2a3e4b7794bd345
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../check-by-name/fetch-latest-version-of-channel.sh        | 6 +++---
 .../check-by-name/fetch-pre-built-by-name-from-channel.sh   | 2 +-
 .../workflows/check-by-name/reproduce.sh                    | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh
index adeff99e82fc..cc8279797538 100755
--- a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh
@@ -3,7 +3,7 @@ echo "Fetching latest version of channel $channel"
 # This is probably the easiest way to get Nix to output the path to a downloaded channel!
 nixpkgs=$(nix-instantiate --find-file nixpkgs -I nixpkgs=channel:"$channel")
 # This file only exists in channels
-rev=$(<"$nixpkgs"/.git-revision)
-echo "Channel $channel is at revision $rev"
+toolingBinariesSha=$(<"$nixpkgs"/.git-revision)
+echo "Channel $channel is at revision $toolingBinariesSha"
 echo "nixpkgs=$nixpkgs" >> "$GITHUB_ENV"
-echo "rev=$rev" >> "$GITHUB_ENV"
+echo "toolingBinariesSha=$toolingbinariesSha" >> "$GITHUB_ENV"
diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-pre-built-by-name-from-channel.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-pre-built-by-name-from-channel.sh
index b2bedd5dea6c..59f9191c2304 100755
--- a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-pre-built-by-name-from-channel.sh
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-pre-built-by-name-from-channel.sh
@@ -1,4 +1,4 @@
 #!/usr/bin/env bash
-echo "Fetching pre-built nixpkgs-check-by-name from channel $channel at revision $rev"
+echo "Fetching pre-built nixpkgs-check-by-name from channel $channel at revision $toolingBinariesSha"
 # Passing --max-jobs 0 makes sure that we won't build anything
 nix-build "$nixpkgs" -A tests.nixpkgs-check-by-name --max-jobs 0
diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh
index c7642e11b84c..c85fd63acc87 100755
--- a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh
@@ -65,9 +65,9 @@ resultToEmoji() {
     fi
 
     echo "### Details"
-    echo "- nixpkgs-check-by-name tool:"
+    echo "- nixpkgs-check-by-name tool binaries:"
     echo "  - Channel: $channel"
-    echo "  - Nixpkgs commit: [$rev](https://github.com/${GITHUB_REPOSITORY}/commit/$rev)"
+    echo "  - Tooling binaries built at nixpkgs commit: [$toolingBinariesSha](https://github.com/${GITHUB_REPOSITORY}/commit/$toolingBinariesSha)"
     echo "  - Store path: \`$(realpath result)\`"
     echo "- Tested Nixpkgs:"
     echo "  - Base branch: $GITHUB_BASE_REF"
