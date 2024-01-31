From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia device nodes not recreated after unloading and reloading kernel module
Date: Wed, 31 Jan 2024 01:58:28 +0000
Message-ID: <285148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285148
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
udev rules for nvidia does not remove the device nodes as kernel modules are being unloaded. when the modules are loaded again, `mknod` will fail with `File exists`. if the device major changed during unload/reload, those device nodes will become unusable.

btw i am curious why don't we just use `nvidia-modprobe`?

### Expected behavior
device nodes are recreated

### Notify maintainers

@Kiskae @nrdxp 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285148
