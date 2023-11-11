From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rename run-nixpkgs-check-by-name.sh to reproduce.sh
Date: Sat, 11 Nov 2023 23:52:01 +0000
Message-ID: <266937.patch.692fc8e68ad6@nixpkgs.nixlore.dev>
In-Reply-To: <266937@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937/commits/692fc8e68ad6d485a9534237f0a7542376a7c929
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../workflows/check-by-name/reproduce.sh      | 79 +++++++++++++++++++
 .../run-nixpkgs-check-by-name.sh              | 79 -------------------
 2 files changed, 79 insertions(+), 79 deletions(-)
 create mode 100755 pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh
 delete mode 100755 pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/run-nixpkgs-check-by-name.sh

diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh
new file mode 100755
index 000000000000..c7642e11b84c
--- /dev/null
+++ b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh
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
diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/run-nixpkgs-check-by-name.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/run-nixpkgs-check-by-name.sh
deleted file mode 100755
index c7642e11b84c..000000000000
--- a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/run-nixpkgs-check-by-name.sh
+++ /dev/null
@@ -1,79 +0,0 @@
-#!/usr/bin/env bash
-echo "Checking whether the check succeeds on the base branch $GITHUB_BASE_REF"
-git checkout -q "$baseSha"
-if baseOutput=$(result/bin/nixpkgs-check-by-name . 2>&1); then
-    baseSuccess=1
-else
-    baseSuccess=
-fi
-printf "%s\n" "$baseOutput"
-
-echo "Checking whether the check would succeed after merging this pull request"
-git checkout -q "$mergedSha"
-if mergedOutput=$(result/bin/nixpkgs-check-by-name . 2>&1); then
-    mergedSuccess=1
-    exitCode=0
-else
-    mergedSuccess=
-    exitCode=1
-fi
-printf "%s\n" "$mergedOutput"
-
-resultToEmoji() {
-    if [[ -n "$1" ]]; then
-        echo ":heavy_check_mark:"
-    else
-        echo ":x:"
-    fi
-}
-
-# Print a markdown summary in GitHub actions
-{
-    echo "| Nixpkgs version | Check result |"
-    echo "| --- | --- |"
-    echo "| Latest base commit | $(resultToEmoji "$baseSuccess") |"
-    echo "| After merging this PR | $(resultToEmoji "$mergedSuccess") |"
-    echo ""
-
-    if [[ -n "$baseSuccess" ]]; then
-        if [[ -n "$mergedSuccess" ]]; then
-            echo "The check succeeds on both the base branch and after merging this PR"
-        else
-            echo "The check succeeds on the base branch, but would fail after merging this PR:"
-            echo "\`\`\`"
-            echo "$mergedOutput"
-            echo "\`\`\`"
-            echo ""
-        fi
-    else
-        if [[ -n "$mergedSuccess" ]]; then
-            echo "The check fails on the base branch, but this PR fixes it, nicely done!"
-        else
-            echo "The check fails on both the base branch and after merging this PR, unknown if only this PRs changes would satisfy the check, the base branch needs to be fixed first."
-            echo ""
-            echo "Failure on the base branch:"
-            echo "\`\`\`"
-            echo "$baseOutput"
-            echo "\`\`\`"
-            echo ""
-            echo "Failure after merging this PR:"
-            echo "\`\`\`"
-            echo "$mergedOutput"
-            echo "\`\`\`"
-            echo ""
-        fi
-    fi
-
-    echo "### Details"
-    echo "- nixpkgs-check-by-name tool:"
-    echo "  - Channel: $channel"
-    echo "  - Nixpkgs commit: [$rev](https://github.com/${GITHUB_REPOSITORY}/commit/$rev)"
-    echo "  - Store path: \`$(realpath result)\`"
-    echo "- Tested Nixpkgs:"
-    echo "  - Base branch: $GITHUB_BASE_REF"
-    echo "  - Latest base branch commit: [$baseSha](https://github.com/${GITHUB_REPOSITORY}/commit/$baseSha)"
-    echo "  - Latest PR commit: [$headSha](https://github.com/${GITHUB_REPOSITORY}/commit/$headSha)"
-    echo "  - Merge commit: [$mergedSha](https://github.com/${GITHUB_REPOSITORY}/commit/$mergedSha)"
-} >> "$GITHUB_STEP_SUMMARY"
-
-exit "$exitCode"
