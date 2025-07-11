From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Required status checks and merge queues
Date: Fri, 11 Jul 2025 09:41:48 +0000
Message-ID: <424273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424273
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(only relevant for committers)

We have [recently enabled required status checks](https://github.com/NixOS/org/pull/134) for the Nixpkgs repo and [merge queues](https://github.com/NixOS/org/pull/149) for the master branch and currently maintained "release" branches (i.e. release-25.05).

For now, every committer is able to bypass these checks and merge anyway (see below). Initially, this will be needed to merge a PR where CI last ran [before ~ June, 18th](https://github.com/NixOS/nixpkgs/pull/415006).

**Please report any other cases where you needed to bypass the rules for merge in https://github.com/NixOS/org/issues/130!**

This will help us make sure we're not blocking any valid use-cases when we eventually disallow bypassing these checks entirely.

Note: Only the GitHub Actions CI is *required* for merge. You still need to check ofborg results and/or confirm everything builds manually.

---

Additionally, here's a quick rundown of how to work with the required status checks in more detail:

1. There is a new item in the PR's check list now, it looks like this:

   https://github.com/user-attachments/assets/a86b24de-da1c-4754-ae01-44d746568c2f

    Until this check is completed, merging the PR is blocked.

2. Once all other jobs passed, this check will become "successful":

   https://github.com/user-attachments/assets/e7a728c0-93ea-4b8f-bfe0-58421421c583

    The PR is now merge-able.

3. PRs targeting a branch using merge queues will usually look like this:

   https://github.com/user-attachments/assets/246180f9-7626-4eb1-883c-39d02bee43f7

   PRs targeting other branches will look like this when merge is blocked:

   https://github.com/user-attachments/assets/fe41c3a0-ed88-4b9a-bcc7-175a4946b96d

    If you need to merge the PR despite failing CI, you'll need to check the box.

4. PRs targeting a branch using merge queues will join the queue, which will be merged once additional checks have completed:

   https://github.com/user-attachments/assets/7b0c1952-2bcf-4bd4-b834-79dd7b4fe2e1

   You can monitor the queue by clicking the [merge queue](https://github.com/NixOS/nixpkgs/queue/master) link at the bottom of the PR, or next to the targeted branch on the repo's [Branches](https://github.com/NixOS/nixpkgs/branches) tab.

   You can monitor the workflows running against the queue by going to the [Actions](https://github.com/NixOS/nixpkgs/actions) tab and selecting [Merge Group](https://github.com/NixOS/nixpkgs/actions/workflows/merge-group.yml).

5. Selecting "Merge without waiting for requirements to be met" on a PR targeting master will skip the merge queue entirely. That's because the merge queue is one of the "requirements" that is being bypassed.

   Bypassing the merge queue will cause the PR to merge directly into master. Any PRs already in the queue will then restart their CI and take longer to merge.

6. Older PRs, which last ran CI before the merge of #415006, will not run the required check; it will remain "expected" indefinitely. In this case, you have multiple options:
    - Re-run CI by closing / opening the PR.
    - Re-run CI by (force) pushing the branch.
    - Merge despite the missing check by checking the box (not recommended).

7. If you need to merge a PR with failing CI for any *other* reasons than the PR being old, please report this in https://github.com/NixOS/org/issues/130.

8. Important note for those merging PRs from the command line via `git`: Except on the master branch, where Merge Queues are required, there is **no protection for `git` merges** so long as your account can bypass required status checks. Merging from the CLI via `git push` will always bypass the status checks. However, merging via `gh pr merge` supports those checks, according to the [documentation](https://cli.github.com/manual/gh_pr_merge).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424273
