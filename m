From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 20:44:48 +0000
Message-ID: <400934.patch.90a5b883645b@nixpkgs.nixlore.dev>
In-Reply-To: <400934@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934/commits/90a5b883645b9b8d0cfe436f28e88d0a999708b4
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is frequent turmoil among reviewers as to how to best organise the
commit history.

This improves on that by clarifying the guidelines.
---
 CONTRIBUTING.md | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index d4a573f5bb3c..d000a07822f3 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
 ## Commit conventions
 [commit-conventions]: #commit-conventions
 
-- Create a commit for each logical unit.
+- Commits should be independent and understandable by themselves.
 
-- Check for unnecessary whitespace with `git diff --check` before committing.
+  For example:
+  - For example, when adding yourself as maintainer in the same pull request,
+    make a separate commit with the message `maintainers: add <handle>`.
+    Add the commit before those making changes to the package or module.
+    See [Nixpkgs Maintainers](./maintainers/README.md) for details.
 
-- If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
-  See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
+- Later commits that undo changes from earlier commits should be combined.
 
-- For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
+  For example:
+  - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
+    See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
+
+> [!Note]
+> Reviewers should _not_ ask commit authors to make changes to the commit history unless it _clearly_ violates a written guideline.
+> Notably there is a wide range of acceptable options for the commit history, ranging from many small independent commits to larger commits that are still independent and understandable by themselves.
 
-- When adding yourself as maintainer in the same pull request, make a separate
-  commit with the message `maintainers: add <handle>`.
-  Add the commit before those making changes to the package or module.
-  See [Nixpkgs Maintainers](./maintainers/README.md) for details.
+- Check for unnecessary whitespace with `git diff --check` before committing.
+
+- For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
 
 - Make sure you read about any commit conventions specific to the area you're touching. See:
   - [Commit conventions](./pkgs/README.md#commit-conventions) for changes to `pkgs`.
