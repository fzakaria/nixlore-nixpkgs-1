From: "j-baker" <j-baker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby 3.1.2 broken when using ca-derivations
Date: Tue, 02 Jan 2024 19:30:46 +0000
Message-ID: <278334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278334
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm aware that ca-derivations is experimental. I'm finding that on 23.11, Ruby does not compile with ca-derivations enabled.

### Steps To Reproduce

Steps to reproduce the behavior: Build ruby with `nixpkgs.config.contentAddressedByDefault = true`. Get 

```
error: build of '/nix/store/dpbvdh8pflzhkwkmjq92zmy85awq4jaw-ruby-3.1.4.drv' on 'ssh-ng://helcache@i-01bfd4ac504a8b1f0.eu-west-1.compute.internal' failed: derivation contains an illegal reference specifier '/0i99q8f7j8dv45qvbx1issri3v1w08z2mkhn5pv23i626zy2r029'
```

in return.

### Expected behavior

Either Ruby has CAD disabled or passes.

### Notify maintainers

@vrthra @manveru @marsam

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
GitHub: https://github.com/NixOS/nixpkgs/issues/278334
