From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.screen's assertion doesn't run, possibly due to confusing semantics around mkIf?
Date: Thu, 16 May 2024 12:52:10 +0000
Message-ID: <312194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312194
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build a machine with:

```
porgrams.screen.enable = false;
programs.screen.screenrc = "foobar";
```

### Expected behavior
This should fail to build, due to this assertion: https://github.com/NixOS/nixpkgs/blob/005028d7e2725a23cf8f87a830363da6badded27/nixos/modules/programs/screen.nix#L27-L32

But the assertion doesn't assert.

As a means of diagnosis, if I remove "lib.mkIf cfg.enable" from line 33, the assertion asserts.

Very confusing!

### Additional context

I noticed this oddity between lib.mkIf, `//`, and assertions, while addressing a PR review comment in an unrelated PR: https://github.com/NixOS/nixpkgs/pull/312187#issuecomment-2115102842

### Notify maintainers

@vrthra 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312194
