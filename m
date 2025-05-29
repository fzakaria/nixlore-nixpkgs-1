From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Thu, 29 May 2025 12:28:07 +0000
Message-ID: <412068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of failing the job, the workflow will now post review comments as "Request Changes". This makes the feedback more readily visible and avoids having to merge despite a failing CI job. It is also a pre-requisite to enable required status checks / required workflows in the future.

Committers are asked to confirm the differences by explicitly dismissing the generated review. After dismissal, the related review comment will automatically be marked as "resolved".

The comments only report warnings and errors. Reviews are automatically dismissed when they have been addressed by the author and no problems remain. If problems remain, existing, still pending, review comments will be updated. If the same problems had already been dismissed earlier, no new review comment will be created either.

Discussed in https://github.com/NixOS/nixpkgs/pull/411709#issuecomment-2916804988

Note: The full content of an example comment for this PR can be found in the summary page for the check-cherry-picks workflow. This is an example based on this PR, which is not a backport, so will only raise warnings for each commit, because there is no commit hash to pick. The workflow can't post the comment in this PR, because it runs in the `pull_request` context right now, which doesn't have the permissions to do so. Posting review comments will only work once the workflow runs in the `pull_request_target` context after merge.

The example doesn't contain a sample of the "please review the diff" case. In this case there will be a collapsable diff displayed in the warning, which is created as a github codeblock of type `diff`. This gives some basic colors for added/removed lines. In the summary page, the commit hashes are display as raw values, but in the comment GitHub will automatically turn them into links to the actual commits, which also allow hovering over them to see the commit message.

## Things done

- [x] Tested the script locally.
- [x] Tested the actions in my fork. 
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412068
base-commit: 0d0bc640d371e9e8c9914c42951b3d6522bc5dda
