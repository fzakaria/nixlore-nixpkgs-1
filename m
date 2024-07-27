From: "thibautbenjamin" <thibautbenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Sat, 27 Jul 2024 10:44:23 +0000
Message-ID: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379
X-GitHub-Login: thibautbenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After a system update, my laptop does not boot anymore. At some point during the booting process, the screen becomes black and I get visual glitches, like some glitchy horizontal green lines. From there, there does not seem to be anything I can do, like dropping in a tty and I could only do a hard shutdown.

### Steps To Reproduce
Update system to the most recent state of  `nixos-unstable`.

### Expected behavior
System boots normally

### Additional context
After a bit of testing and bisecting, I could pin down the exact commit where the issue starts appearing: 7c3815ab71cf6819c0aefb7eba4b4f2be2e85997. I have currently pinned the input to the previous commit, where I do not encounter the issue. 

I am trying to run this on a Lenovo legion laptop, with dual gpu AMD/Nvidia. It also runs the mediatek mt7921e for the wifi card. I have little knowledge on kernel/low level stuff, but I am happy to help, give more info and do more testing with some guidance.


### Metadata
This is the metadata for the system pinned to the previous commit, on which I can boot:

```console
nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11.20240718.4ede20c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/nskn5gl69hpp5cwanr4hkli8jzplqaxh-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330379
