From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autoPatchelfHook is incomplete
Date: Mon, 22 Jan 2024 01:33:42 +0000
Message-ID: <282749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282749
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

autoPatchelfHook only adds `runtimeDependencies` to executables, not shared libraries. but in the below scenario:
```
executable -> dlopen(lib1.so);
lib1.so -> dlopen(lib2.so);
```
`lib1.so`'s rpath is used to find `lib2.so`. This is the case for electron apps, because electron ships a `libEGL.so`, which is `dlopen`'d by electron, and `dlopen`s `libGL.so.1`

### Steps To Reproduce
Steps to reproduce the behavior:
1. run most electron apps
2. see ` Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory` in the logs

### Expected behavior
`libGL.so.1` loads successfully

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/282749
