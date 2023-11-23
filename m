From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcachefs: fix lib.kernel.option miss use.
Date: Thu, 23 Nov 2023 15:53:55 +0000
Message-ID: <269454.patch.86b9120436fa@nixpkgs.nixlore.dev>
In-Reply-To: <269454@nixpkgs.nixlore.dev>
References: <269454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269454/commits/86b9120436fa1d51d1764b94afe93512b6636090
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

option is a function not a set.

(cherry picked from commit 34a58ce86ff61f35c839f8f776036259d59e3c84)
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index d144ce62dc27..c002a4fee116 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -97,7 +97,7 @@ let
           lib.elem (kernel.structuredExtraConfig.BCACHEFS_FS or null) [
             lib.kernel.module
             lib.kernel.yes
-            lib.kernel.option.yes
+            (lib.kernel.option lib.kernel.yes)
           ]
         )
       );
