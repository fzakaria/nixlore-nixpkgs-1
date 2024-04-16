From: "jugendhacker" <jugendhacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lazy-options.json` build failed
Date: Tue, 16 Apr 2024 09:49:11 +0000
Message-ID: <304511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304511
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Seems like #300343 introduced a dependency on `config.system.stateVersion` inside the default of `base_url`, which make `lazy-options.json` fail to build with:

```
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build a `nixpkgs.lib.nixosSystem` based on `nixpkgs.url = "github:nixos/nixpkgs/release-23.11"`

### Expected behavior

System builds fine

### Screenshots

### Additional context

### Notify maintainers

@tcmal @illdefined 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/304511
