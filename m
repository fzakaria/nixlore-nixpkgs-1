From: "GiulioCocconi" <GiulioCocconi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg: using the `gpg-agent` outside the sandbox
Date: Thu, 25 Apr 2024 08:09:45 +0000
Message-ID: <306731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306731
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed Nix on an Ubuntu Server machine. When I run `gpg` inside a nix-shell it complains that the `gpg-agent`'s version is lower than expected, so it doesn't use the sandboxed one.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Check that your system `gpg-agent` is running and its version is lower than the one provided by Nix.
2.  Create a `shell.nix` file with `gnupg` as the only package.
3.  Enter the sandbox and verify that `gnupg` and `gpg-agent` have the same version.
4.  Run any command with `gpg`, it complains that `gpg-agent` is outdated.

### Expected behavior
`gnupg` using the `gpg-agent` provided by nix.

### Notify maintainers
@fpletz @vrthra 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-28-generic, Ubuntu, 23.10 (Mantic Minotaur), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/0vyi8f8l8cya10dmgfrj0df2iqxlhiyi-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306731
