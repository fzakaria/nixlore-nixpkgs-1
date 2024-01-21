From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sbcl: missing sourceProvenance declarations
Date: Sun, 21 Jan 2024 03:54:14 +0000
Message-ID: <282476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282476
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On platforms that don't use `clisp` for bootstrapping, `sbcl` uses binary native code for bootstrapping without properly declaring it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build `sbcl` on a platform that doesn't use `clisp` (`x86_64-darwin`, `i686-linux`, `armv7l-linux`, `armv6l-linux`, `x86_64-freebsd` or `x86_64-solaris` at this point) with `NIXPKGS_ALLOW_NONSOURCE=0` set
2. Watch your machine run binary native code fetched from the Internet

### Expected behavior
Fail to evaluate due to a `binaryNativeCode` declaration.

### Additional context
It may be possible to enable `clisp` bootstrapping on `i686-linux`. I successfully bootstrapped `sbcl` this way in a non-Nix context, but I currently don't have such a machine at hand.

### Notify maintainers
Will do.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-8-amd64, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/nixpkgs`
```


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282476
