From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-in-initrd: systemd-makefs only added if autoFormat = yes
Date: Thu, 14 Dec 2023 21:52:18 +0000
Message-ID: <274310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274310
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos/modules/system/boot/systemd/initrd.nix` currently has a conditional:

```
(lib.mkIf needMakefs "${cfg.package}/lib/systemd/systemd-makefs")
```

`needMakefs` is defined as this:
```
needMakefs = lib.any (fs: fs.autoFormat) fileSystems;
```

However, this is only one part of the picture. I can also add the `x-systemd.makefs` option to a `fileSystems` entry to cause a dependency on `systemd-makefs@some-device-path.service` (or just do it explicitly by `requires`).

~`systemd-growfs` is also missing entirely~ dealt with online in stage 2

### Expected behavior
I think we should ship `systemd-makefs` by default with systemd-in-initrd.

### Notify maintainers

@ElvishJerricco 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274310
