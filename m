From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Sat, 11 Nov 2023 23:52:00 +0000
Message-ID: <266937.patch.13c3f7ebead0@nixpkgs.nixlore.dev>
In-Reply-To: <266937@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937/commits/13c3f7ebead075df40344d3928c9a8e4445bbdf1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit moves the chunks of shellcode in
.github/workflows/check-by-name.yml into individual scripts.

What remains in .github/workflows/check-by-name.yml are three-line
scripts which:

  1. Dump the environment to the console
  2. Set `-x` so the following command is printed in
     properly-escaped form, which developers can simply paste to their
     own shell to reproduce the command
  3. exec() into the file containing the shellcode which previously
     comprised that step.

This ensures that if a test fails, the PR author doesn't have to
rummage around in the bowels of github in order to reproduce the
failure locally.
---
 .github/workflows/check-by-name.yml           | 151 +++---------------
 .../check-by-name/check-mergeability.sh       |  30 ++++
 .../determine-channel-for-dependencies.sh     |  12 ++
 .../check-by-name/determine-pr-hashes.sh      |   5 +
 .../fetch-latest-version-of-channel.sh        |   9 ++
 .../fetch-pre-built-by-name-from-channel.sh   |   4 +
 .../run-nixpkgs-check-by-name.sh              |  79 +++++++++
 7 files changed, 157 insertions(+), 133 deletions(-)
 create mode 100755 pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/check-mergeability.sh
 create mode 100755 pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-channel-for-dependencies.sh
 create mode 100755 pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-pr-hashes.sh
 create mode 100755 pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh
 create mode 100755 pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-pre-built-by-name-from-channel.sh
 create mode 100755 pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/run-nixpkgs-check-by-name.sh

diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
index c6cd142bfa61..18efd181e049 100644
--- a/.github/workflows/check-by-name.yml
+++ b/.github/workflows/check-by-name.yml
@@ -21,34 +21,9 @@ jobs:
         env:
           GH_TOKEN: ${{ github.token }}
         run: |
-          # This checks for mergeability of a pull request as recommended in
-          # https://docs.github.com/en/rest/guides/using-the-rest-api-to-interact-with-your-git-database?apiVersion=2022-11-28#checking-mergeability-of-pull-requests
-          while true; do
-            echo "Checking whether the pull request can be merged"
-            prInfo=$(gh api \
-              -H "Accept: application/vnd.github+json" \
-              -H "X-GitHub-Api-Version: 2022-11-28" \
-              /repos/"$GITHUB_REPOSITORY"/pulls/${{ github.event.pull_request.number }})
-            mergeable=$(jq -r .mergeable <<< "$prInfo")
-            mergedSha=$(jq -r .merge_commit_sha <<< "$prInfo")
-
-            if [[ "$mergeable" == "null" ]]; then
-              # null indicates that GitHub is still computing whether it's mergeable
-              # Wait a couple seconds before trying again
-              echo "GitHub is still computing whether this PR can be merged, waiting 5 seconds before trying again"
-              sleep 5
-            else
-              break
-            fi
-          done
-
-          if [[ "$mergeable" == "true" ]]; then
-            echo "The PR can be merged, checking the merge commit $mergedSha"
-          else
-            echo "The PR cannot be merged, it has a merge conflict"
-            exit 1
-          fi
-          echo "mergedSha=$mergedSha" >> "$GITHUB_ENV"
+          env
+          set -x
+          exec pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/check-mergeability.sh
       - uses: actions/checkout@v4
         with:
           # pull_request_target checks out the base branch by default
@@ -57,117 +32,27 @@ jobs:
           fetch-depth: 2
       - name: Determining PR git hashes
         run: |
-          # For pull_request_target this is the same as $GITHUB_SHA
-          echo "baseSha=$(git rev-parse HEAD^1)" >> "$GITHUB_ENV"
-
-          echo "headSha=$(git rev-parse HEAD^2)" >> "$GITHUB_ENV"
+          env
+          set -x
+          exec pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-pr-hashes.sh
       - uses: cachix/install-nix-action@v23
       - name: Determining channel to use for dependencies
         run: |
-          echo "Determining which channel to use for PR base branch $GITHUB_BASE_REF"
-          if [[ "$GITHUB_BASE_REF" =~ ^(release|staging|staging-next)-([0-9][0-9]\.[0-9][0-9])$ ]]; then
-              # Use the release channel for all PRs to release-XX.YY, staging-XX.YY and staging-next-XX.YY
-              channel=nixos-${BASH_REMATCH[2]}
-              echo "PR is for a release branch, using release channel $channel"
-          else
-              # Use the nixos-unstable channel for all other PRs
-              channel=nixos-unstable
-              echo "PR is for a non-release branch, using unstable channel $channel"
-          fi
-          echo "channel=$channel" >> "$GITHUB_ENV"
+          env
+          set -x
+          exec pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-channel-for-dependencies.sh
       - name: Fetching latest version of channel
         run: |
-          echo "Fetching latest version of channel $channel"
-          # This is probably the easiest way to get Nix to output the path to a downloaded channel!
-          nixpkgs=$(nix-instantiate --find-file nixpkgs -I nixpkgs=channel:"$channel")
-          # This file only exists in channels
-          rev=$(<"$nixpkgs"/.git-revision)
-          echo "Channel $channel is at revision $rev"
-          echo "nixpkgs=$nixpkgs" >> "$GITHUB_ENV"
-          echo "rev=$rev" >> "$GITHUB_ENV"
+          env
+          set -x
+          exec pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh
       - name: Fetching pre-built nixpkgs-check-by-name from the channel
         run: |
-          echo "Fetching pre-built nixpkgs-check-by-name from channel $channel at revision $rev"
-          # Passing --max-jobs 0 makes sure that we won't build anything
-          nix-build "$nixpkgs" -A tests.nixpkgs-check-by-name --max-jobs 0
+          env
+          set -x
+          exec pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-pre-built-by-name-from-channel.sh
       - name: Running nixpkgs-check-by-name
         run: |
-          echo "Checking whether the check succeeds on the base branch $GITHUB_BASE_REF"
-          git checkout -q "$baseSha"
-          if baseOutput=$(result/bin/nixpkgs-check-by-name . 2>&1); then
-            baseSuccess=1
-          else
-            baseSuccess=
-          fi
-          printf "%s\n" "$baseOutput"
-
-          echo "Checking whether the check would succeed after merging this pull request"
-          git checkout -q "$mergedSha"
-          if mergedOutput=$(result/bin/nixpkgs-check-by-name . 2>&1); then
-            mergedSuccess=1
-            exitCode=0
-          else
-            mergedSuccess=
-            exitCode=1
-          fi
-          printf "%s\n" "$mergedOutput"
-
-          resultToEmoji() {
-            if [[ -n "$1" ]]; then
-              echo ":heavy_check_mark:"
-            else
-              echo ":x:"
-            fi
-          }
-
-          # Print a markdown summary in GitHub actions
-          {
-            echo "| Nixpkgs version | Check result |"
-            echo "| --- | --- |"
-            echo "| Latest base commit | $(resultToEmoji "$baseSuccess") |"
-            echo "| After merging this PR | $(resultToEmoji "$mergedSuccess") |"
-            echo ""
-
-            if [[ -n "$baseSuccess" ]]; then
-              if [[ -n "$mergedSuccess" ]]; then
-                echo "The check succeeds on both the base branch and after merging this PR"
-              else
-                echo "The check succeeds on the base branch, but would fail after merging this PR:"
-                echo "\`\`\`"
-                echo "$mergedOutput"
-                echo "\`\`\`"
-                echo ""
-              fi
-            else
-              if [[ -n "$mergedSuccess" ]]; then
-                echo "The check fails on the base branch, but this PR fixes it, nicely done!"
-              else
-                echo "The check fails on both the base branch and after merging this PR, unknown if only this PRs changes would satisfy the check, the base branch needs to be fixed first."
-                echo ""
-                echo "Failure on the base branch:"
-                echo "\`\`\`"
-                echo "$baseOutput"
-                echo "\`\`\`"
-                echo ""
-                echo "Failure after merging this PR:"
-                echo "\`\`\`"
-                echo "$mergedOutput"
-                echo "\`\`\`"
-                echo ""
-              fi
-            fi
-
-            echo "### Details"
-            echo "- nixpkgs-check-by-name tool:"
-            echo "  - Channel: $channel"
-            echo "  - Nixpkgs commit: [$rev](https://github.com/${GITHUB_REPOSITORY}/commit/$rev)"
-            echo "  - Store path: \`$(realpath result)\`"
-            echo "- Tested Nixpkgs:"
-            echo "  - Base branch: $GITHUB_BASE_REF"
-            echo "  - Latest base branch commit: [$baseSha](https://github.com/${GITHUB_REPOSITORY}/commit/$baseSha)"
-            echo "  - Latest PR commit: [$headSha](https://github.com/${GITHUB_REPOSITORY}/commit/$headSha)"
-            echo "  - Merge commit: [$mergedSha](https://github.com/${GITHUB_REPOSITORY}/commit/$mergedSha)"
-          } >> "$GITHUB_STEP_SUMMARY"
-
-          exit "$exitCode"
-
+          env
+          set -x
+          exec pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/run-nixpkgs-check-by-name.sh
diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/check-mergeability.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/check-mergeability.sh
new file mode 100755
index 000000000000..e9570248558a
--- /dev/null
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/check-mergeability.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env bash
+# This checks for mergeability of a pull request as recommended in
+# https://docs.github.com/en/rest/guides/using-the-rest-api-to-interact-with-your-git-database?apiVersion=2022-11-28#checking-mergeability-of-pull-requests
+
+while true; do
+    echo "Checking whether the pull request can be merged"
+    prInfo=$(gh api \
+                -H "Accept: application/vnd.github+json" \
+                -H "X-GitHub-Api-Version: 2022-11-28" \
+                /repos/"$GITHUB_REPOSITORY"/pulls/${{ github.event.pull_request.number }})
+    mergeable=$(jq -r .mergeable <<< "$prInfo")
+    mergedSha=$(jq -r .merge_commit_sha <<< "$prInfo")
+
+    if [[ "$mergeable" == "null" ]]; then
+        # null indicates that GitHub is still computing whether it's mergeable
+        # Wait a couple seconds before trying again
+        echo "GitHub is still computing whether this PR can be merged, waiting 5 seconds before trying again"
+        sleep 5
+    else
+        break
+    fi
+done
+
+if [[ "$mergeable" == "true" ]]; then
+    echo "The PR can be merged, checking the merge commit $mergedSha"
+else
+    echo "The PR cannot be merged, it has a merge conflict"
+    exit 1
+fi
+echo "mergedSha=$mergedSha" >> "$GITHUB_ENV"
diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-channel-for-dependencies.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-channel-for-dependencies.sh
new file mode 100755
index 000000000000..510b8488d62e
--- /dev/null
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-channel-for-dependencies.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env bash
+echo "Determining which channel to use for PR base branch $GITHUB_BASE_REF"
+if [[ "$GITHUB_BASE_REF" =~ ^(release|staging|staging-next)-([0-9][0-9]\.[0-9][0-9])$ ]]; then
+    # Use the release channel for all PRs to release-XX.YY, staging-XX.YY and staging-next-XX.YY
+    channel=nixos-${BASH_REMATCH[2]}
+    echo "PR is for a release branch, using release channel $channel"
+else
+    # Use the nixos-unstable channel for all other PRs
+    channel=nixos-unstable
+    echo "PR is for a non-release branch, using unstable channel $channel"
+fi
+echo "channel=$channel" >> "$GITHUB_ENV"
diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-pr-hashes.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-pr-hashes.sh
new file mode 100755
index 000000000000..022eb1266688
--- /dev/null
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-pr-hashes.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env bash
+# For pull_request_target this is the same as $GITHUB_SHA
+echo "baseSha=$(git rev-parse HEAD^1)" >> "$GITHUB_ENV"
+
+echo "headSha=$(git rev-parse HEAD^2)" >> "$GITHUB_ENV"
diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh
new file mode 100755
index 000000000000..adeff99e82fc
--- /dev/null
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env bash
+echo "Fetching latest version of channel $channel"
+# This is probably the easiest way to get Nix to output the path to a downloaded channel!
+nixpkgs=$(nix-instantiate --find-file nixpkgs -I nixpkgs=channel:"$channel")
+# This file only exists in channels
+rev=$(<"$nixpkgs"/.git-revision)
+echo "Channel $channel is at revision $rev"
+echo "nixpkgs=$nixpkgs" >> "$GITHUB_ENV"
+echo "rev=$rev" >> "$GITHUB_ENV"
diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-pre-built-by-name-from-channel.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-pre-built-by-name-from-channel.sh
new file mode 100755
index 000000000000..b2bedd5dea6c
--- /dev/null
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-pre-built-by-name-from-channel.sh
@@ -0,0 +1,4 @@
+#!/usr/bin/env bash
+echo "Fetching pre-built nixpkgs-check-by-name from channel $channel at revision $rev"
+# Passing --max-jobs 0 makes sure that we won't build anything
+nix-build "$nixpkgs" -A tests.nixpkgs-check-by-name --max-jobs 0
diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/run-nixpkgs-check-by-name.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/run-nixpkgs-check-by-name.sh
new file mode 100755
index 000000000000..c7642e11b84c
--- /dev/null
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/run-nixpkgs-check-by-name.sh
@@ -0,0 +1,79 @@
+#!/usr/bin/env bash
+echo "Checking whether the check succeeds on the base branch $GITHUB_BASE_REF"
+git checkout -q "$baseSha"
+if baseOutput=$(result/bin/nixpkgs-check-by-name . 2>&1); then
+    baseSuccess=1
+else
+    baseSuccess=
+fi
+printf "%s\n" "$baseOutput"
+
+echo "Checking whether the check would succeed after merging this pull request"
+git checkout -q "$mergedSha"
+if mergedOutput=$(result/bin/nixpkgs-check-by-name . 2>&1); then
+    mergedSuccess=1
+    exitCode=0
+else
+    mergedSuccess=
+    exitCode=1
+fi
+printf "%s\n" "$mergedOutput"
+
+resultToEmoji() {
+    if [[ -n "$1" ]]; then
+        echo ":heavy_check_mark:"
+    else
+        echo ":x:"
+    fi
+}
+
+# Print a markdown summary in GitHub actions
+{
+    echo "| Nixpkgs version | Check result |"
+    echo "| --- | --- |"
+    echo "| Latest base commit | $(resultToEmoji "$baseSuccess") |"
+    echo "| After merging this PR | $(resultToEmoji "$mergedSuccess") |"
+    echo ""
+
+    if [[ -n "$baseSuccess" ]]; then
+        if [[ -n "$mergedSuccess" ]]; then
+            echo "The check succeeds on both the base branch and after merging this PR"
+        else
+            echo "The check succeeds on the base branch, but would fail after merging this PR:"
+            echo "\`\`\`"
+            echo "$mergedOutput"
+            echo "\`\`\`"
+            echo ""
+        fi
+    else
+        if [[ -n "$mergedSuccess" ]]; then
+            echo "The check fails on the base branch, but this PR fixes it, nicely done!"
+        else
+            echo "The check fails on both the base branch and after merging this PR, unknown if only this PRs changes would satisfy the check, the base branch needs to be fixed first."
+            echo ""
+            echo "Failure on the base branch:"
+            echo "\`\`\`"
+            echo "$baseOutput"
+            echo "\`\`\`"
+            echo ""
+            echo "Failure after merging this PR:"
+            echo "\`\`\`"
+            echo "$mergedOutput"
+            echo "\`\`\`"
+            echo ""
+        fi
+    fi
+
+    echo "### Details"
+    echo "- nixpkgs-check-by-name tool:"
+    echo "  - Channel: $channel"
+    echo "  - Nixpkgs commit: [$rev](https://github.com/${GITHUB_REPOSITORY}/commit/$rev)"
+    echo "  - Store path: \`$(realpath result)\`"
+    echo "- Tested Nixpkgs:"
+    echo "  - Base branch: $GITHUB_BASE_REF"
+    echo "  - Latest base branch commit: [$baseSha](https://github.com/${GITHUB_REPOSITORY}/commit/$baseSha)"
+    echo "  - Latest PR commit: [$headSha](https://github.com/${GITHUB_REPOSITORY}/commit/$headSha)"
+    echo "  - Merge commit: [$mergedSha](https://github.com/${GITHUB_REPOSITORY}/commit/$mergedSha)"
+} >> "$GITHUB_STEP_SUMMARY"
+
+exit "$exitCode"
