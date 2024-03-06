From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swapDevices defining swap files should not be removed in the VM variant
Date: Wed, 06 Mar 2024 04:47:12 +0000
Message-ID: <293665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293665
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qemu-vm` module [clears the configured `swapDevices` when `useDefaultFilesystems` is false](https://github.com/NixOS/nixpkgs/blob/8c458f3eebae73ece6938f9295d90803df7e99cb/nixos/modules/virtualisation/qemu-vm.nix#L1295).

This makes sense in the context of swap partitions, as the default VM configuration does not declare any. There is no reason, however, for swap files to be disabled in VMs - they can be created in the default VM filesystem just fine.

When the `device` field in a `swapDevices` entry contains a path, it is treated as a file. Such entries should not be removed from the list in VMs.

I'm not sure how to go about fixing this. @T0astBread, do you have any ideas perhaps?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293665
