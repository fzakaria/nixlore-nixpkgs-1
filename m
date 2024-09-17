From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python package snowflake-connector-python has a couple of incorrect dependencies
Date: Tue, 17 Sep 2024 13:15:20 +0000
Message-ID: <342538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342538
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`snowflake-connector-python` package lists `oscrypto` and `pycryptodomex` as dependencies but upstream uses `cryptography` instead.

### Steps To Reproduce
Steps to reproduce the behavior:
1. list dependencies of `snowflake-connector-python` package
2. compare it to the dependencies listed by upstream

### Expected behavior
`oscrypto` and `pycryptodomex` should not be in the dependencies list, but `cryptography` should

### Screenshots
n/a

### Additional context
https://github.com/snowflakedb/snowflake-connector-python/blob/3c8255935b9aebc2edee8de3913959f86596739f/setup.cfg#L48

### Notify maintainers
@r-ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342538
