From: "naidneelttil" <naidneelttil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Runtime Error Bug in the unnethack Nixpkgs
Date: Wed, 28 Feb 2024 16:23:50 +0000
Message-ID: <292113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292113
X-GitHub-Login: naidneelttil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

when attempting to run this program it immediately gives a buffer overflow detected error
the stacktrace seems to indicate the issue originated on line 15 of .wrapped_unnethack in the nix store.
after getting the error it also alters the terminal. making nothing typed in visible.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  run the command `nix run "nixpkgs#unnethack"`

### Expected behavior
I expect the program to run without a buffer overflow detected and the terminal not to be effected.

### Screenshots
If applicable, add screenshots to help explain your problem.
this is what it looks like when the program is run:
![image](https://github.com/NixOS/nixpkgs/assets/42349380/f04b4d5a-5ae3-4e6f-9f71-77453de12d1c)

### Additional context
 N/A

### Notify maintainers
@trofi
@Profpatsch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.9-200.fc39.x86_64, Fedora Linux, 39.20240113.0 (Silverblue), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - nixpkgs: `/var/home/naidneelttil/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292113
