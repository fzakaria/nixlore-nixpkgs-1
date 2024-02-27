From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unstableGitUpdater: follow current versioning conventions
Date: Tue, 27 Feb 2024 08:40:56 +0000
Message-ID: <291760.patch.84353d578e72@nixpkgs.nixlore.dev>
In-Reply-To: <291760@nixpkgs.nixlore.dev>
References: <291760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291760/commits/84353d578e72bbe45e0ec13c858924c1a872a2fc
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see NixOS/rfcs#147 and #280312
---
 pkgs/common-updater/unstable-updater.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index 29b7fcf19679..f3f380ab75d8 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -10,7 +10,7 @@
 # commit.
 { url ? null # The git url, if empty it will be set to src.gitRepoUrl
 , branch ? null
-, stableVersion ? false # Use version format according to RFC 107 (i.e. LAST_TAG+date=YYYY-MM-DD)
+, stableVersion ? false # Use version format according to RFC 147 (i.e. LAST_TAG-unstable-YYYY-MM-DD or 0-unstable-YYYY-MM-DD)
 , tagPrefix ? "" # strip this prefix from a tag name when using stable version
 , shallowClone ? true
 }:
@@ -92,12 +92,12 @@ let
         done
         if [[ -z "$last_tag" ]]; then
             echo "Cound not found a tag within last 10000 commits" > /dev/stderr
-            exit 1
+            last_tag="0"
         fi
         if [[ -n "$tag_prefix" ]]; then
           last_tag="''${last_tag#$tag_prefix}"
         fi
-        new_version="$last_tag+date=$commit_date"
+        new_version="$last_tag-unstable-$commit_date"
     fi
     popd
     # ${coreutils}/bin/rm -rf "$tmpdir"
