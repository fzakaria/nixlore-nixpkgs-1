From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btrbk: extraPackages is still required
Date: Sun, 02 Jun 2024 14:21:38 +0000
Message-ID: <316676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316676
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

https://github.com/NixOS/nixpkgs/pull/272646 says

> Therefore the extraPackages option isn't required any more and a deprecation warning will be shown if used

but it's not true. Consider the case where there is a client and a server, only the client has instances, and the server only has ssh keys. If lz4 compression is used, the stream compress option is only present on the client and sending snapshots from the server fails.

### Steps To Reproduce
Steps to reproduce the behavior:
See https://github.com/NixOS/nixpkgs/pull/275847, it highlights the shortcomings of the current module

### Expected behavior
A clear and concise description of what you expected to happen.

cc @onny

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
GitHub: https://github.com/NixOS/nixpkgs/issues/316676
