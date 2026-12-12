From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] live555: fix updateScript and primary source URL
Date: Sat, 12 Dec 2026 12:45:28 +0000
Message-ID: <601322.patch.9554a1d33f86@nixpkgs.nixlore.dev>
In-Reply-To: <601322@nixpkgs.nixlore.dev>
References: <601322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601322/commits/9554a1d33f8679ec1f47f3838550b774a44a047e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit cf51f949c65381404ec33231d673a3b0124bfb9f)
---
 pkgs/by-name/li/live555/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/live555/package.nix b/pkgs/by-name/li/live555/package.nix
index f57e237f974f..beda8c546528 100644
--- a/pkgs/by-name/li/live555/package.nix
+++ b/pkgs/by-name/li/live555/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     urls = [
-      "http://www.live555.com/liveMedia/public/live.${finalAttrs.version}.tar.gz"
+      "https://download.live555.com/live.${finalAttrs.version}.tar.gz"
       "https://src.rrz.uni-hamburg.de/files/src/live555/live.${finalAttrs.version}.tar.gz"
       "https://download.videolan.org/contrib/live555/live.${finalAttrs.version}.tar.gz"
       "mirror://sourceforge/slackbuildsdirectlinks/live.${finalAttrs.version}.tar.gz"
@@ -130,10 +130,18 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = writeScript "update-live555" ''
     #!/usr/bin/env nix-shell
     #!nix-shell -i bash -p curl common-updater-scripts
-
-    # Expect the text in format of '2025.05.24:'
-    new_version="$(curl -s ${finalAttrs.meta.changelog} |
-      head -n1 | tr -d ':')"
+    set -euo pipefail
+
+    # download.live555.com only hosts the latest release, so take the version
+    # from the tarball published there rather than from the changelog, which
+    # can list a release before its tarball is available.
+    new_version="$(curl -fsSL https://download.live555.com/ |
+      { grep -oE 'live\.[0-9]{4}\.[0-9]{2}\.[0-9]{2}\.tar\.gz' || true; } |
+      sed -E 's/^live\.(.*)\.tar\.gz$/\1/' | sort -uV | tail -n1)"
+    if [[ ! "$new_version" =~ ^[0-9]{4}\.[0-9]{2}\.[0-9]{2}$ ]]; then
+      echo "update-live555: could not determine the latest version" >&2
+      exit 1
+    fi
     update-source-version live555 "$new_version"
   '';
 
