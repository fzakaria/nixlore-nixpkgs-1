From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genericUpdater: pass patchlevel-unstable correctly to shell script
Date: Sun, 03 Nov 2024 18:50:55 +0000
Message-ID: <353467.patch.5010ef5ebfd8@nixpkgs.nixlore.dev>
In-Reply-To: <353467@nixpkgs.nixlore.dev>
References: <353467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353467/commits/5010ef5ebfd897c83c8234a774c468d6b1870762
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix escaping of ${10}
---
 pkgs/common-updater/generic-updater.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/common-updater/generic-updater.nix b/pkgs/common-updater/generic-updater.nix
index 2ebfb0fa6fc2..6baad1ca3e9e 100644
--- a/pkgs/common-updater/generic-updater.nix
+++ b/pkgs/common-updater/generic-updater.nix
@@ -42,7 +42,7 @@ let
     ignored_versions="$7"
     rev_prefix="$8"
     odd_unstable="$9"
-    patchlevel_unstable="$${10}"
+    patchlevel_unstable="''${10}"
 
     [[ -n "$name" ]] || name="$UPDATE_NIX_NAME"
     [[ -n "$pname" ]] || pname="$UPDATE_NIX_PNAME"
