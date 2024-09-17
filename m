From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Or-tools: wrong path in the configuration file
Date: Tue, 17 Sep 2024 12:05:11 +0000
Message-ID: <342520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342520
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The configuration file in or-tools derivation `$out/share/minizinc/solvers/ortools.msc` points to a weird relative path:
```
╰─❯ cat /nix/store/5ybvzq64glnkzipsvq0vgm1nwagqcyif-or-tools-9.4/share/minizinc/solvers/ortools.msc                                                                                                            ─╯
{
…
  "mznlib": "../ortools",
  "executable": "../../../nix/store/5ybvzq64glnkzipsvq0vgm1nwagqcyif-or-tools-9.4/bin/fzn-ortools",
…
}
```
This path may exist if the package is installed globally, but not if it is only available in the current shell.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install or-tools, and inspec the `$out/share/minizinc/solver/ortools.msc` file.

### Expected behavior
I expect the configuration to point to existing files.

### Notify maintainers

@andersk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Tested in b8697e57f10292a6165a20f03d2f42920dfaf973

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342520
