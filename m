From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: satty segfaults after updating nixpkgs
Date: Wed, 06 Nov 2024 20:46:56 +0000
Message-ID: <354080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354080
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I updated nixpkgs from 5633bcff0c6162b9e4b5f1264264611e950c8ec7 (Oct 9) to 4aa36568d413aca0ea84a1684d2d46f55dbabad7 (Nov 5, latest nixos-unstable), after that satty started crashes for
```sh
cat test.png | satty --filename -
```
png file can be captured with `grim - > test.png`

Crash output:
```
[1]    109447 done                              cat test.png |
       109448 segmentation fault (core dumped)  nix run 'nixpkgs/4aa36568#satty' -- --filename -
```
### Steps To Reproduce
Steps to reproduce the behavior:
```sh
# works
cat test.png | nix run 'nixpkgs/5633bcff#satty' -- --filename -
# not
cat test.png | nix run 'nixpkgs/4aa36568#satty' -- --filename -
```
### Expected behavior
No crash

### Screenshots
\-

### Additional context
I use wayland

### Notify maintainers

@pinpox @donovanglover

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241105.4aa3656`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354080
