From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Irqbalance doesn't work when enabled via nixos module
Date: Mon, 06 Jan 2025 12:17:04 +0000
Message-ID: <371415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371415
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When enabling irqbalance via nixos module it can't work and will fail with error messages like this:
```
Jan 06 12:15:14 werblount irqbalance[1415]: Cannot change IRQ 121 affinity: Read-only file system
Jan 06 12:15:14 werblount irqbalance[1415]: IRQ 121 affinity is now unmanaged
Jan 06 12:15:14 werblount irqbalance[1415]: Cannot change IRQ 154 affinity: Read-only file system
Jan 06 12:15:14 werblount irqbalance[1415]: IRQ 154 affinity is now unmanaged
Jan 06 12:15:14 werblount irqbalance[1415]: Cannot change IRQ 152 affinity: Read-only file system
Jan 06 12:15:14 werblount irqbalance[1415]: IRQ 152 affinity is now unmanaged
Jan 06 12:15:14 werblount irqbalance[1415]: Cannot change IRQ 160 affinity: Read-only file system
Jan 06 12:15:14 werblount irqbalance[1415]: IRQ 160 affinity is now unmanaged
Jan 06 12:15:14 werblount irqbalance[1415]: Cannot change IRQ 159 affinity: Read-only file system
Jan 06 12:15:14 werblount irqbalance[1415]: IRQ 159 affinity is now unmanaged
Jan 06 12:15:14 werblount irqbalance[1415]: Cannot change IRQ 157 affinity: Read-only file system
Jan 06 12:15:14 werblount irqbalance[1415]: IRQ 157 affinity is now unmanaged
Jan 06 12:15:14 werblount irqbalance[1415]: Cannot change IRQ 153 affinity: Read-only file system
Jan 06 12:15:14 werblount irqbalance[1415]: IRQ 153 affinity is now unmanaged
Jan 06 12:15:14 werblount irqbalance[1415]: Cannot change IRQ 151 affinity: Read-only file system
Jan 06 12:15:14 werblount irqbalance[1415]: IRQ 151 affinity is now unmanaged
Jan 06 12:15:14 werblount irqbalance[1415]: Cannot change IRQ 158 affinity: Read-only file system
Jan 06 12:15:14 werblount irqbalance[1415]: IRQ 158 affinity is now unmanaged
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. enable irqbalance via services.irqbalance.enable = true

## Expected behavior

that irqbalance works as expected

## Screenshots

## Additional context

this happens because the systemd service has "ProtectKernelTunables=yes" set. This will prevent irqbalance changing kernel tunables like setting irqs to specific cpus.

setting `systemd.services.irqbalance.serviceConfig.ProtectKernelTunables = "no";` manually is a workarround.

it seems to be the systemd config comes from upstream (where it's fixed now)
https://github.com/Irqbalance/irqbalance/issues/308

but the latest release doesn't seem to include the fix yet.

## Metadata

## Notify maintainers

@moni

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371415
