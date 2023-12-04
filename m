From: "nyawox" <nyawox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error: node-red cannot be found in pkgs
Date: Mon, 04 Dec 2023 10:48:14 +0000
Message-ID: <272008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272008
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After [this](https://github.com/NixOS/nixpkgs/commit/0a37316d6cfea44280f4470b6867a711a24606bd) commit, just enabling `services.node-red.enable` does not work because node-red package is under `nodePackages`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Just enable `services.node-red.enable`
### Expected behavior
Pull `node-red` package correctly

### Screenshots
![screenshot_2023-12-04-194452](https://github.com/NixOS/nixpkgs/assets/93813719/7e028e59-85f0-4f88-ab85-d5fe5c86342e)

### Additional context
I think the package option should be something like this
`package = mkPackageOption pkgs "nodePackages.node-red" { };`
instead of
`package = mkPackageOption pkgs "node-red" { };`
easy fix I guess
### Notify maintainers

I don't know where `meta.maintainers` is found for nixos modules

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272008
