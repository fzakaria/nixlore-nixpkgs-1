From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] workflows/{pr,push}: init
Date: Sun, 08 Jun 2025 12:36:22 +0000
Message-ID: <415006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415006
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series of commits introduces two wrapper workflows `pr` and `push`, which call most of the other workflows.

The primary goal here is, to give us a good base to enable "required status checks". Those work by looking for specific job names. With the old structure, we would have to add all the required jobs to the respective branch protection rule separately - and whenever we added or removed a job or just changed a required job's name, we'd risk blocking PRs from merging entirely. Those would always have to be kept in-sync. With the single "PR" workflow that is introduced here, there is another option: We can then just add a single job `required-to-merge` at the end of this new workflow. This would depend on all other jobs in there and thus only pass when all others do. We can then set up this single job for the branch protection rule. A loud enough comment near that job should prevent accidental renames. And we can easily add or remove jobs from the list of required jobs by adding `needs` to that job - without needing to touch the branch protection rules. Neither this "required to merge" job nor branch protection rules are introduced in this PR, yet.

There is also another future benefit that we can take advantage of: With this base, we can implement something to solve https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2888568813 without artifact hackery.

On its own, this PR doesn't give us much except some cosmetics:
- I decided to split all the jobs up into 4 main groups:
  - Check: Not looking at the code at all, just at git stuff: Right target branch? Good cherry picks? Potentially also commit messages etc.
  - Lint: Static code analysis / formatting: treefmt, nixpkgs-vet, nix parse check.
  - Eval: Everything that evals, but doesn't build, yet.
  - Build: Everything that actually builds something. Manuals, lib-tests, shell.nix.
  
  This split gives us a nice consistent UI (see screenshot below). The status check names are prefixed accordingly and the summary page has collapsed items.
- In some cases, much shorter job names, which display much nicer in the graphical display in the summary page.
- A single summary page with all artifacts and all jobs listed - much better experience for PR authors. They don't need to click on the right job details, because almost all of them will lead them to the right page. Also easier to see from those summary pages which jobs for that PR failed together.

![2025-06-08T14:08:43,488858777+02:00](https://github.com/user-attachments/assets/17c5783b-4c97-493d-88ea-aeb520478535)

This also has one downside: It's harder to go through the "Actions" tab and search for failures of specific workflows. They are all grouped in the "PR" workflow now. I think this is outweighed by the ability to use required status checks, though. Heavily so.

The first commit is taken out of #414800 to ease rebasing once that's merged. 

TODO:
- [x] This needs adjustments in `nixpkgs-review`, because the `Eval` workflow to fetch the artifacts from is now `PR`. https://github.com/Mic92/nixpkgs-review/pull/500

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/415006
base-commit: 7837dfcd8243c6ce017b140ce7d49e7f74f36620
