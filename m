From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `environment.binsh` does no sanity checking
Date: Wed, 29 Nov 2023 17:04:51 +0000
Message-ID: <270978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270978
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A user I was interacting with on discord set `environment.binsh = pkgs.fish;` in an attempt to change their login shell. Naturally, the world immediately blew up. It wasn't even pointing at the binary, to be clear, but the root directory of the store object. They were lead down this path partly by the nixos wiki, which has already been changed to not even list the option on that page.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `environment.binsh = pkgs.fish;` in `configuration.nix`
2. rebuild
3. watch the fireworks

### Expected behavior
While such "skill issue" problems cannot be solved in any particular totality, given the consequences of a bad value here, I do think it's reasonable for the `binsh` activation script to check that the link target is a runnable program that seems, on cursory examination, to act like a posix-compliant `sh`. If it does not seem to be, and there is an existing link, it could print a conspicuous error message and leave the existing link in place.

Since some valid targets may examine arg0, we may need to alter the temporary link to sit inside a hidden directory or the like, when examining behavior.

Even just checking that it is in fact an executable file would be a big improvement.

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270978
