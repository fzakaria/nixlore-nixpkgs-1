From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] workflows/reviewers: actually ping maintainers when undrafting
Date: Tue, 10 Jun 2025 20:13:02 +0000
Message-ID: <415680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#411160 introduced a regression when undrafting a PR: Maintainers will not be pinged right now. That's because the job is failing silently (still marked as success) with:

```
jq: error: Could not open file comparison/maintainers.json: No such file or directory
```

There's two things wrong here:
- Because we don't set the runtime shell for the workflow explicitly, `-o pipefail` is not enabled ([docs](https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions#defaultsrunshell)).
- We don't download the comparison artifact properly from the other workflow run. We look up the run-id, wait for the artifact to appear... but then don't use the run-id to actually target that workflow.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/415680
base-commit: 4fec52fbde98b3fad2834c6b8574cb955a664fc8
