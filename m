From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] unstableGitUpdater: Support non-shallow clones in tag search
Date: Fri, 12 Jan 2024 13:37:49 +0000
Message-ID: <280501.patch.460374eb0422@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501/commits/460374eb04229b5e5ed2bb4a9ddaf76cecef3717
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/unstable-updater.nix | 28 +++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index fc23090e050b..2d63a250aa64 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -80,17 +80,25 @@ let
     commit_sha="$(${git}/bin/git show -s --pretty='format:%H')"
     last_tag=""
     if [[ -z "$hardcode_zero_version" ]]; then
-        depth=100
-        while (( $depth < 10000 )); do
-            last_tag="$(${git}/bin/git describe --tags --abbrev=0 2> /dev/null || true)"
-            if [[ -n "$last_tag" ]]; then
-                break
-            fi
-            ${git}/bin/git fetch --depth="$depth" --tags
-            depth=$(( $depth * 2 ))
-        done
+        if [[ "$shallow_clone" == "1" ]]; then
+            depth=100
+            while (( $depth < 10000 )); do
+                last_tag="$(${git}/bin/git describe --tags --abbrev=0 2> /dev/null || true)"
+                if [[ -n "$last_tag" ]]; then
+                    break
+                fi
+                ${git}/bin/git fetch --depth="$depth" --tags
+                depth=$(( $depth * 2 ))
+            done
+        else
+          last_tag="$(${git}/bin/git describe --tags --abbrev=0 2> /dev/null || true)"
+        fi
         if [[ -z "$last_tag" ]]; then
-            echo "Cound not find a tag within last 10000 commits" > /dev/stderr
+            if [[ "$shallow_clone" == "1" ]]; then
+                echo "Cound not find a tag within last 10000 commits" > /dev/stderr
+            else
+                echo "Cound not find a tag" > /dev/stderr
+            fi
             exit 1
         fi
         if [[ -n "$tag_prefix" ]]; then
