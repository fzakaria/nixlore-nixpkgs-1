From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "git-branchless: fix build"
Date: Mon, 09 Sep 2024 19:36:41 +0000
Message-ID: <340854.patch.faeae2cd5cbd@nixpkgs.nixlore.dev>
In-Reply-To: <340854@nixpkgs.nixlore.dev>
References: <340854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340854/commits/faeae2cd5cbd12d1ee514fce4dcfc57daeb9d01c
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c7c4a6094ffa5a4693f423e17585f7902fc4e115.

Merged too soon and contains actual failures
---
 .../git-branchless/default.nix                  | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/applications/version-management/git-branchless/default.nix b/pkgs/applications/version-management/git-branchless/default.nix
index 241453c6651a..d3d4efd2478b 100644
--- a/pkgs/applications/version-management/git-branchless/default.nix
+++ b/pkgs/applications/version-management/git-branchless/default.nix
@@ -53,23 +53,6 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_switch_pty"
     "--skip=test_next_ambiguous_interactive"
     "--skip=test_switch_auto_switch_interactive"
-    "--skip=test_amend_undo"
-    "--skip=test_switch_pty"
-    "--skip=test_next_ambiguous_interactive"
-    "--skip=test_switch_auto_switch_interactive"
-    "--skip=test_move_branch_on_merge_conflict_resolution"
-    "--skip=test_move_branches_after_move"
-    "--skip=test_move_delete_checked_out_branch"
-    "--skip=test_move_no_reapply_squashed_commits"
-    "--skip=test_move_orphaned_root"
-    "--skip=test_restore_snapshot_basic"
-    "--skip=test_restore_snapshot_delete_file_only_in_index"
-    "--skip=test_restore_snapshot_deleted_files"
-    "--skip=test_sync_basic"
-    "--skip=test_sync_no_delete_main_branch"
-    "--skip=test_undo_doesnt_make_working_dir_dirty"
-    "--skip=test_undo_move_refs"
-    "--skip=test_undo_noninteractive"
   ];
 
   meta = with lib; {
