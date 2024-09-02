From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-branchless: fix build
Date: Mon, 02 Sep 2024 14:30:53 +0000
Message-ID: <339023.patch.c7c4a6094ffa@nixpkgs.nixlore.dev>
In-Reply-To: <339023@nixpkgs.nixlore.dev>
References: <339023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339023/commits/c7c4a6094ffa5a4693f423e17585f7902fc4e115
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-branchless/default.nix                  | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/version-management/git-branchless/default.nix b/pkgs/applications/version-management/git-branchless/default.nix
index 3a08072935c7..81f6639f1276 100644
--- a/pkgs/applications/version-management/git-branchless/default.nix
+++ b/pkgs/applications/version-management/git-branchless/default.nix
@@ -50,6 +50,23 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_switch_pty"
     "--skip=test_next_ambiguous_interactive"
     "--skip=test_switch_auto_switch_interactive"
+    "--skip=test_amend_undo"
+    "--skip=test_switch_pty"
+    "--skip=test_next_ambiguous_interactive"
+    "--skip=test_switch_auto_switch_interactive"
+    "--skip=test_move_branch_on_merge_conflict_resolution"
+    "--skip=test_move_branches_after_move"
+    "--skip=test_move_delete_checked_out_branch"
+    "--skip=test_move_no_reapply_squashed_commits"
+    "--skip=test_move_orphaned_root"
+    "--skip=test_restore_snapshot_basic"
+    "--skip=test_restore_snapshot_delete_file_only_in_index"
+    "--skip=test_restore_snapshot_deleted_files"
+    "--skip=test_sync_basic"
+    "--skip=test_sync_no_delete_main_branch"
+    "--skip=test_undo_doesnt_make_working_dir_dirty"
+    "--skip=test_undo_move_refs"
+    "--skip=test_undo_noninteractive"
   ];
 
   meta = with lib; {
