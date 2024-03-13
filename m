From: "Martin1887" <Martin1887@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RD image overlaps OS image
Date: Wed, 13 Mar 2024 17:47:53 +0000
Message-ID: <295660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295660
X-GitHub-Login: Martin1887
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In a Pinebook Pro using the SD image instead of nixos-install and TowBoot, as recommended in the documentation, modifying the kernel or the kernel parameters produces a generation that fails to boot with the obscure message 'RD image overlaps OS image'.

### Steps To Reproduce
1. Create a new configuration that modifies the `boot.kernelPackages` attribute.
2. `sudo nixos-rebuild switch`.
3. `sudo reboot`.
4. Select the last generation in the boot entry.
5. The last generation cannot be booted, with the message `RD image overlays OS image`, and the previous generation is booted instead.

### Expected behavior
The last generation is booted after selecting it after the reboot.

### Screenshots
N/A.

### Additional context
I think the problem is modifying the kernel or kernel parameters in the SD image, but I'm not sure. The problem could also be specific of Pinebook Pro, but I think it is a problem of using a SD image instead of nixos-install. This problem should be mentioned in the documentation if not solved, and probably recommending using nixos-install with detailed instructions instead of using the SD image for a serious usage.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295660
