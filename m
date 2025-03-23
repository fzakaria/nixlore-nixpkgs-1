From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "Undo todo removal"
Date: Sun, 23 Mar 2025 16:46:16 +0000
Message-ID: <392440.patch.644f1d2b7931@nixpkgs.nixlore.dev>
In-Reply-To: <392440@nixpkgs.nixlore.dev>
References: <392440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392440/commits/644f1d2b7931459bba107a4ecbdde7c12b7e5cf3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unjustified premature merge that goes against our guidelines and the
decision of another committer.

This revert commit 7ef7b9244402d49d6b6985b2ac279db6b8ba0b4b.
---
 nixos/lib/make-disk-image.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index cc9a667ccccd..25d801a0ea1c 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -447,8 +447,7 @@ let
     mkdir -p $root
 
     # Copy arbitrary other files into the image
-    # Semi-shamelessly copied from make-etc.sh. I (@copumpkin) shall factor this stuff out as part of
-    # https://github.com/NixOS/nixpkgs/issues/23052.
+    # Semi-shamelessly copied from make-etc.sh.
     set -f
     sources_=(${lib.concatStringsSep " " sources})
     targets_=(${lib.concatStringsSep " " targets})
