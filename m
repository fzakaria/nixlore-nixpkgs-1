From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no variation of `nix-shell` and `openssl` causes all of openssl's files to be findable via environment variable
Date: Mon, 11 Mar 2024 21:16:21 +0000
Message-ID: <295124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295124
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
doing `nix-shell -p openssl openssl.dev` should bring the files into scope so a package relying on the "system openssl instalation" will be buildable in the traditional (non-nix) way.

the only thing that is actually set in this way is NIX_LDFLAGS

i don't want do have to rebuild by entire project every time because nix bypasses the regular caching of my build system.

specifically, i want to be able to build rust crates that rely on openssl without resorting to anything silly like rust2nix or flakes or wrapping my entire build, dependancies and all,  in a nix derivation

these may be fine for nixpkgs, which only has to build that package once, but for small hobby projects, it is infuriating.

every time i always make some hack involving setting two different environment variables to two different store paths.

this should be handlable in a simple shellHook.  i believe python uses something like that in buildPythonApplication.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295124
