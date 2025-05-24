From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] workflows/get-merge-commit: support merge conflicts, run as step in main jobs
Date: Sat, 24 May 2025 07:26:48 +0000
Message-ID: <410430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410430
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR addresses two main issues with the `get-merge-commit` re-usable workflow:
1. It creates noise in the checks list for each PR, because each run is a separate job.
2. It doesn't support merge conflicts well. In this case, it would just error out and not run dependent jobs.

Merge conflicts are now handled by running on the head commit instead of the merge commit (and on the merge-base commit instead of the target commit). This allows running workflows with useful feedback, even while a PR is conflicted.

I had already mentioned the ideas for this PR in https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2902344883. There's one notable difference: We can't go back to `refs/pull/xxx/merge`, instead we must move remaining users off of it as well. That's because I made the following observation: This magic branch uses the same merge commit that is exposed in `github.event.pull_request.merge_commit_sha` (or the API response, respectively). When a new merge commit is trying to be created, the `mergeable` field changes to `null` (that's what we know about already, we use it in the get-merge-commit.sh script). But while that's the case, the `merge_commit_sha` field **keeps the old value**. This means it also keeps the old value, when the merge request becomes conflicted. TLDR: Workflows running with `refs/pull/xxx/merge` might run on outdated commits. For example, when you push changes to an already conflicted PR, those workflows will not take your changes into account and just repeat running against the same old temporary merge commit again and again.

Thus, we now use the new `get-merge-commit` composite action in those jobs, too. Since we can't get off of it, I not only moved it to the composite action, but also rewrote the script in `actions/github-script`, which is considerably shorter and easier to understand than the bash script we had before. ~ 80 lines -> ~ 40 lines.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/410430
base-commit: 8478792697beaa87b2af774a1a040569bbddae6d
