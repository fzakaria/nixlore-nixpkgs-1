From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] unstableGitUpdater: Drop --bare cloning
Date: Sat, 27 Apr 2024 20:10:44 +0000
Message-ID: <307295.patch.bd0b57956d99@nixpkgs.nixlore.dev>
In-Reply-To: <307295@nixpkgs.nixlore.dev>
References: <307295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307295/commits/bd0b57956d9996e5d312b5fac1dafc4d35248866
X-GitHub-Login: WGUNDERWOOD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It messes with tags
---
 pkgs/common-updater/unstable-updater.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index 5dd4b5609023..1a417ebad3f5 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -84,9 +84,7 @@ let
       # Get info about HEAD from a shallow git clone
       tmpdir="$(mktemp -d)"
 
-      cloneArgs=(
-        --bare
-      )
+      cloneArgs=()
 
       if [[ "$shallow_clone" == "1" ]]; then
           cloneArgs+=(--depth=1)
@@ -120,7 +118,7 @@ let
                   last_tag="$(git describe --tags --abbrev=0 --match "''${tag_format}" 2> /dev/null || true)"
               fi
           else
-              last_tag="$(git describe --tags --abbrev=0 2> --match "''${tag_format}" /dev/null || true)"
+              last_tag="$(git describe --tags --abbrev=0 --match "''${tag_format}" 2> /dev/null || true)"
           fi
           if [[ -z "$last_tag" ]]; then
               last_tag="0"
