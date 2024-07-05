From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cherry-picks check is generally incorrect
Date: Fri, 05 Jul 2024 20:06:11 +0000
Message-ID: <324889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324889
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Any backport PR with merge conflicts will fail CI.

### Steps To Reproduce
Backport a PR that can't be automatically backported (with the `release-2x.xx` label).

### Expected behavior
No CI error.

### Screenshots
n/a

### Additional context
If I was backporting a PR manually, that means there were merge conflicts during automatic backport that had to be resolved manually.
In other words, every manually backported PR would end up getting CI error spam.

See #324885, #324886 for examples.

This check is fundamentally broken due to the use of git; some semantic diffing tool should be considered instead.

### Notify maintainers
@risicle

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324889
