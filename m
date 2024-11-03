From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genericUpdater: silence grep in version_is_ignored
Date: Sun, 03 Nov 2024 18:45:19 +0000
Message-ID: <353464.patch.ea6d3fa2f597@nixpkgs.nixlore.dev>
In-Reply-To: <353464@nixpkgs.nixlore.dev>
References: <353464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353464/commits/ea6d3fa2f5972966d65c87f3e6e59e3bf4b6a162
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version_is_ignored must not emit matching versions on stdout, as that violates the commit protocol.
---
 pkgs/common-updater/generic-updater.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/common-updater/generic-updater.nix b/pkgs/common-updater/generic-updater.nix
index 2ebfb0fa6fc2..1ce41d732c1d 100644
--- a/pkgs/common-updater/generic-updater.nix
+++ b/pkgs/common-updater/generic-updater.nix
@@ -54,7 +54,7 @@ let
 
     function version_is_ignored() {
       local tag="$1"
-      [ -n "$ignored_versions" ] && ${grep} -E -e "$ignored_versions" <<< "$tag"
+      [ -n "$ignored_versions" ] && ${grep} -q -E -e "$ignored_versions" <<< "$tag"
     }
 
     function version_is_unstable() {
