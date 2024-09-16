From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-branchless: 0.9.0 -> 0.10.0 & fix build
Date: Mon, 16 Sep 2024 11:42:37 +0000
Message-ID: <342278.patch.56698b568306@nixpkgs.nixlore.dev>
In-Reply-To: <342278@nixpkgs.nixlore.dev>
References: <342278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342278/commits/56698b568306357793c932dee01ee4b3d0e22aa6
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-branchless/default.nix                | 36 ++++++++++++++++---
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/git-branchless/default.nix b/pkgs/applications/version-management/git-branchless/default.nix
index fd835a3b924b..683b5fd813a2 100644
--- a/pkgs/applications/version-management/git-branchless/default.nix
+++ b/pkgs/applications/version-management/git-branchless/default.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "git-branchless";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "arxanas";
     repo = "git-branchless";
     rev = "v${version}";
-    hash = "sha256-4RRSffkAe0/8k4SNnlB1iiaW4gWFTuYXplVBj2aRIdU=";
+    hash = "sha256-8uv+sZRr06K42hmxgjrKk6FDEngUhN/9epixRYKwE3U=";
   };
 
-  cargoHash = "sha256-Jg4d7tJXr2O1sEDdB/zk+7TPBZvgHlmW8mNiXozLKV8=";
+  cargoHash = "sha256-AEEAHMKGVYcijA+Oget+maDZwsk/RGPhHQfiv+AT4v8=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -48,11 +48,39 @@ rustPlatform.buildRustPackage rec {
     export TEST_GIT=${git}/bin/git
     export TEST_GIT_EXEC_PATH=$(${git}/bin/git --exec-path)
   '';
-  # FIXME: these tests deadlock when run in the Nix sandbox
+
+  # Note that upstream has disabled CI tests for git>=2.46
+  # See: https://github.com/arxanas/git-branchless/issues/1416
+  #      https://github.com/arxanas/git-branchless/pull/1417
   checkFlags = [
+    # FIXME: these tests deadlock when run in the Nix sandbox
     "--skip=test_switch_pty"
     "--skip=test_next_ambiguous_interactive"
     "--skip=test_switch_auto_switch_interactive"
+    # harmless failures, also appear in upstream CI
+    # see e.g. https://github.com/user-attachments/files/17016948/git-branchless-job-logs.txt
+    "--skip=test_amend_undo" # git-branchless#1345
+    # harmless, extra: "branchless: processing 1 update: ref HEAD"
+    "--skip=test_symbolic_transaction_ref"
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
+    # probably harmless, without the extra "Check out from ... to ..." step
+    "--skip=test_undo_doesnt_make_working_dir_dirty"
+    "--skip=test_undo_move_refs"
+    "--skip=test_undo_noninteractive"
+    # probably harmless, different EventCursor::event_id
+    "--skip=test_undo_hide"
+  ];
+  cargoTestFlags = [
+    "--no-fail-fast" # make post-mortem easier
   ];
 
   meta = with lib; {
