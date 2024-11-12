From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: unburden-home-dir
Date: Tue, 12 Nov 2024 06:41:40 +0000
Message-ID: <355358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355358
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`unburden-home-dir` allows users to move cache files from browsers, etc. off their home directory, i.e. on a local harddisk or tmpfs and replace them with a symbolic link to the new location (e.g. on `/tmp/` or `/scratch/`) upon login. Optionally the contents of the directories and files can be removed instead of moved.

This is helpful at least in the following cases:

- The idea-giving case are big workstation setups where `$HOME` is on NFS and all those caches put an unnecessary burden (hence the name) on the file server since caching over NFS doesn’t have the best performance and may clog the NFS server, too.

- A similar case, but with different purpose is reducing I/O on mobile devices like laptops or netbooks to extend the battery life or reduce the wearing down of CF or SD cards, e.g. in single board computers like the [Raspberry Pi](https://www.raspberrypi.org/) or [ALIX](http://www.pcengines.ch/alix.htm) or [APU](http://www.pcengines.ch/apu.htm) boards: Moving browser caches etc. off the real disk into a tmpfs filesystem reduces the amount of disk I/O which reduces the power consumption of the disk.

- Another type of use case for unburden-home-dir is to reduce disk space usage, e.g. on devices with small disk space but a lot of RAM as seen often on boxes with flash disks or early netbooks, e.g. the first EeePC with 4GB disk space and 2GB RAM. In this case you want to move off as many cache files, etc. as possible to some tmpfs filesystem, e.g. `/tmp/`.

- It may also help to reduce the amount of needed backup disk space by keeping those files in places where they don’t get backed up. In that case it’s an alternative to keeping the blacklist in your backup software up-to-date.

- Another pragmatic use case may be to stay — as a user — within a given disk quota. :-)

**Metadata**

* homepage URL: [unburden-home-dir.readthedocs.io/](https://unburden-home-dir.readthedocs.io/)
* source URL: https://github.com/xtaran/unburden-home-dir
* license: GPL2
* platforms: unix

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355358
