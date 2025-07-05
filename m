From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sat, 05 Jul 2025 20:50:03 +0000
Message-ID: <422793.patch.58cbf97df6bd@nixpkgs.nixlore.dev>
In-Reply-To: <422793@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793/commits/58cbf97df6bddbc697f63afc9d41b7fb12440063
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have been using the Git-generated `Revert "..."` and `Reapply "..."`
format. Explicitly document its usage.

While we're at it, also explain some basic conventions on how reverts
should be done.
---
 CONTRIBUTING.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 8694c7fe96d5..975ffff12e37 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -524,6 +524,12 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
   - [Commit conventions](./nixos/README.md#commit-conventions) for changes to `nixos`.
   - [Commit conventions](./doc/README.md#commit-conventions) for changes to `doc`, the Nixpkgs manual.
 
+- When reverting a commit, use the generated summary line `Revert "..."` and `Reapply "..."`.
+  For repeated reverts and reapply commits, the summary line it may be simplified if it gets too complex.
+  Include an explanation for why the revert is needed in the commit message body.
+  If there are any additional fixes, put the fixes in separate commits.
+  The revert commit should only revert the original change.
+
 ### Writing good commit messages
 [writing-good-commit-messages]: #writing-good-commit-messages
 
