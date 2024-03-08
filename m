From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `alsa-ucm-conf` refers to `/bin/rm` and `/bin/mkdir`
Date: Fri, 08 Mar 2024 01:11:33 +0000
Message-ID: <294170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294170
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

To fix this bug  #294048 (problem with microphone), I needed to run `sudo alsactl init`. Unfortunately, this fails as it tries to access `/bin/rm` and `/bin/mkdir`. Manually linking it like:
```
$ sudo ln -s /run/current-system/sw/bin/rm /bin
$ sudo ln -s /run/current-system/sw/bin/mkdir /bin
```
make i work… but it is not really the way NixOs works ^^'

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `sudo alsactl init` (you might want to backup the alsa configuration, as I guess it can reinitialize some configuration?)

### Notify maintainers

@AndersonTorres 

### Metadata
From NixOs 23.11 b8697e57f10292a6165a20f03d2f42920dfaf973

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294170
