From: "ccellado" <ccellado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Builder cert failure: darwin.linux-builder
Date: Wed, 27 Dec 2023 15:35:52 +0000
Message-ID: <277131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277131
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the `nix run nixpkgs#darwin.linux-builder` and building for, in my case, `aarch64-linux` builder fails with `SSL error` when trying to download `nix cache info`

Fixes manually with`cp /etc/ssl/certs/ca-certificates.crt /tmp/nix-vm.XXXXX/certs/`

### Steps To Reproduce
Install builder using latest nix docs
Build something with it

### Expected behavior
Certs automatically copied to builder for the `run` command

### Screenshots

### Additional context

### Notify maintainers

@Enzime @lheckemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.1`
 - channels(taikatytto): `"darwin, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277131
