From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: uswsusp
Date: Sun, 10 Mar 2024 07:22:53 +0000
Message-ID: <294669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294669
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

It's a great tool to hibernate the system without the help of the kernel. It allows to get hibernation even if you're using hardware with bugged kernel driver which prevents the kernel-based hibernation. Personally I have https://bugzilla.kernel.org/show_bug.cgi?id=204611 and both suspend/hibernation lead to multiple display blinks and system hang so I can't save the work when the battery is discharged.

It needs a special handling in initramfs (see the linked AUR package) and a systemd-hibernate.service override to integrate with the system, e.g.:
```
[Service]
ExecStart=
ExecStartPre=-/usr/bin/run-parts -v -a pre /usr/lib/systemd/system-sleep
ExecStart=/usr/bin/s2disk
ExecStartPost=-/usr/bin/run-parts -v --reverse -a post /usr/lib/systemd/system-sleep
```

**Metadata**

* homepage URL: http://suspend.sourceforge.net/
* source URL: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/suspend-utils.git (the AUR package may be of help: https://aur.archlinux.org/packages/uswsusp-git)
* license: gpl2
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294669
