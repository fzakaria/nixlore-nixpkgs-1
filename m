From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] workflows/check-bash-scripts: add shfmt
Date: Sun, 03 Nov 2024 20:36:59 +0000
Message-ID: <353490.patch.926ba8ec9028@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490/commits/926ba8ec9028eacd520eba15e4ee03c941a122c6
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consistency is key.
---
 .editorconfig                            |  9 ++++++++
 .github/workflows/check-bash-scripts.yml | 27 ++++++++++++++++++------
 shell.nix                                |  3 ++-
 3 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index 1d2259154e48..4b1382dd6de3 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -39,6 +39,15 @@ indent_size = 2
 [*.{pl,pm,py,sh}]
 indent_size = 4
 
+# Picked up by shfmt, too.
+[*.sh]
+indent_style = space
+indent_size = 4
+shell_variant = bash
+binary_next_line = true
+switch_case_indent = true
+space_redirects = true
+
 # Match gemfiles, set indent to spaces with width of two
 [Gemfile]
 indent_size = 2
diff --git a/.github/workflows/check-bash-scripts.yml b/.github/workflows/check-bash-scripts.yml
index 7ba524c134df..351d148ea5bd 100644
--- a/.github/workflows/check-bash-scripts.yml
+++ b/.github/workflows/check-bash-scripts.yml
@@ -1,6 +1,6 @@
 # This file was copied from check-nix-format.yml for the logic to apply
 # this only to those files which are already conforming on the target branch.
-name: Check that shell scripts are shellcheck-ed
+name: Check that shell scripts are formatted and shellcheck-ed
 
 on:
   pull_request_target:
@@ -28,9 +28,9 @@ jobs:
           git worktree add "$base" "$baseRev"
           echo "baseRev=$baseRev" >> "$GITHUB_ENV"
           echo "base=$base" >> "$GITHUB_ENV"
-      - name: Get Nixpkgs revision for shellcheck
+      - name: Get Nixpkgs revision for shellcheck and shfmt
         run: |
-          # Pin to a commit from nixpkgs-unstable to avoid e.g. building shellcheck
+          # Pin to a commit from nixpkgs-unstable to avoid e.g. building shellcheck or shfmt
           # from staging.
           # This should not be a URL, because it would allow PRs to run arbitrary code in CI!
           rev=$(jq -r .rev ci/pinned-nixpkgs.json)
@@ -40,10 +40,11 @@ jobs:
           # explicitly enable sandbox
           extra_nix_config: sandbox = true
           nix_path: nixpkgs=${{ env.url }}
-      - name: Install shellcheck
-        run: "nix-env -f '<nixpkgs>' -iAP shellcheck"
+      - name: Install shellcheck and shfmt
+        run: "nix-env -f '<nixpkgs>' -iAP shellcheck shfmt"
       - name: Check that shell scripts are conforming
         run: |
+          shfmtFiles=()
           shellcheckFiles=()
 
           # TODO: Make this more parallel
@@ -70,6 +71,13 @@ jobs:
                 continue
             esac
 
+            # Ignore files that weren't already formatted
+            if [[ -n "$source" ]] && ! shfmt --diff ${{ env.base }}/"$source" >/dev/null; then
+              echo "Ignoring file $file because it's not formatted in the base commit"
+            elif ! shfmt --diff "$dest"; then
+              shfmtFiles+=("$dest")
+            fi
+
             # Ignore files that weren't already shellcheck-ed
             if [[ -n "$source" ]] && ! shellcheck ${{ env.base }}/"$source" >/dev/null; then
               echo "Ignoring file $file because it's not shellcheck-ed in the base commit"
@@ -78,6 +86,13 @@ jobs:
             fi
           done < <(git diff -z --name-status ${{ env.baseRev }} -- '*.sh')
 
+          if (( "${#shfmtFiles[@]}" > 0 )); then
+            echo "Some new/changed shell scripts are not properly formatted"
+            echo "Please go to the Nixpkgs root directory, run \`nix-shell\`, then:"
+            echo "shfmt -w ${shfmtFiles[*]@Q}"
+            echo
+          fi
+
           if (( "${#shellcheckFiles[@]}" > 0 )); then
             echo "Some new/changed shell scripts are not properly shellcheck-ed"
             echo "Please go to the Nixpkgs root directory, run \`nix-shell\`, then:"
@@ -85,6 +100,6 @@ jobs:
             echo
           fi
 
-          if (( "${#shellcheckFiles[@]}" > 0 ))
+          if (( "${#shfmtFiles[@]}" + "${#shellcheckFiles[@]}" > 0 ))
             exit 1
           fi
diff --git a/shell.nix b/shell.nix
index e274c26b3b32..12f9a5df4a2f 100644
--- a/shell.nix
+++ b/shell.nix
@@ -26,7 +26,8 @@ pkgs.mkShellNoCC {
     # Helper to review Nixpkgs PRs
     # See CONTRIBUTING.md
     nixpkgs-review
-    # Linter for shell scripts
+    # Linter and Formatter for shell scripts
     shellcheck
+    shfmt
   ];
 }
