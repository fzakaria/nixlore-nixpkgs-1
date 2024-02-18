From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config seemed to set efiSysMountPoint to `/boot` isntead of `/boot/efi` in inappropriate situations
Date: Sun, 18 Feb 2024 21:27:59 +0000
Message-ID: <289848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289848
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rephrasing/summary of https://github.com/NixOS/nixpkgs/issues/275365.

### Describe the bug
One day, I woke up and couldn't rebuild my config. It would complain that it could not find the bootloader. This seemed to be due to a failing regex search over the output of a `bootctl` query.

Eventually I set my hardware config's `boot.loader.efi.efiSysMountPoint = "/boot/efi";` and the problem went away.

I [made a little effort](https://github.com/NixOS/nixpkgs/issues/275365#issuecomment-1869852970) to figure out whether nixos-generate-config still produces this issue, and it seems like it does, but I identified [a mysterious commented out line](https://github.com/NixOS/nixpkgs/blame/6a9bfbfa1001235034f486b52791830451bf0bf1/nixos/modules/installer/tools/nixos-generate-config.pl#L678) that used to set `efiSysMountPoint` to `/boot/efi` as required, which gives me hope that someone, at some point, understood what might have gone wrong here.

The problem might reside in generate-config, or it might just require making that regex a bit more flexible.

### Additional context
See the prior issue https://github.com/NixOS/nixpkgs/issues/275365 where I was more confused for whole investigation.

### Notify maintainers

I initially tried to notify @obadz, who was git blamed for [the commented out line](https://github.com/NixOS/nixpkgs/blame/6a9bfbfa1001235034f486b52791830451bf0bf1/nixos/modules/installer/tools/nixos-generate-config.pl#L678) in generate-config, but they didn't respond.
@lheckemann might understand this aspect of generate-config's responsibilities.
@waldheinz is [blamed for the systemd-boot regex](https://github.com/NixOS/nixpkgs/blame/a44665ce2c16a24bd048baf21594e5930d2da131/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L276).

I hope there's enough information there to make a decision, if not feel free to ask me to fetch more.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289848
