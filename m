From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] unstableGitUpdater: Try full history if failed to find any tags in shallow clone
Date: Fri, 12 Jan 2024 13:37:50 +0000
Message-ID: <280501.patch.3cd4a35e7102@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501/commits/3cd4a35e710230c2e19838a4f45c555280e66e14
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/unstable-updater.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index 2d63a250aa64..91047e685531 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -90,19 +90,20 @@ let
                 ${git}/bin/git fetch --depth="$depth" --tags
                 depth=$(( $depth * 2 ))
             done
+
+            if [[ -z "$last_tag" ]]; then
+                # To be extra sure, check if full history helps with finding a tag
+                git fetch --tags
+                last_tag="$(${git}/bin/git describe --tags --abbrev=0 2> /dev/null || true)"
+            fi
         else
-          last_tag="$(${git}/bin/git describe --tags --abbrev=0 2> /dev/null || true)"
+            last_tag="$(${git}/bin/git describe --tags --abbrev=0 2> /dev/null || true)"
         fi
         if [[ -z "$last_tag" ]]; then
-            if [[ "$shallow_clone" == "1" ]]; then
-                echo "Cound not find a tag within last 10000 commits" > /dev/stderr
-            else
-                echo "Cound not find a tag" > /dev/stderr
-            fi
-            exit 1
+            last_tag="0"
         fi
         if [[ -n "$tag_prefix" ]]; then
-          last_tag="''${last_tag#$tag_prefix}"
+            last_tag="''${last_tag#$tag_prefix}"
         fi
         if [[ ! "$last_tag" =~ ^[[:digit:]] ]]; then
             echo "Last tag '$last_tag' (after removing prefix '$tag_prefix') does not start with a digit" > /dev/stderr
