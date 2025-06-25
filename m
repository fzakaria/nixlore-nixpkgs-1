From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-unlock: respect x-systemd mount options
Date: Wed, 25 Jun 2025 05:47:46 +0000
Message-ID: <419473.c3003417377@nixpkgs.nixlore.dev>
In-Reply-To: <419473@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473#issuecomment-3003417377
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an alternative to systemd-udev-settle that waits for all disks to be probed that isn’t deprecated?

No, because that's not what you're supposed to do. The idea of waiting for all devices to be probed doesn't generally make sense, since more devices can come online later, which is why it's deprecated. You're supposed to add orderings so that the service doesn't start until after all the drives you need have appeared. Yes, only one drive earns the `/dev/disk/by-uuid/` link, but every drive should have its own links throughout `/dev/disk/` that you should order after.

```nix
systemd.services.unlock-bcachefs-foo.after = map (p: utils.escapeSystemdPath p + ".device") [
  "/dev/disk/by-id/ata-foo"
  "/dev/disk/by-id/ata-bar"
  "/dev/disk/by-id/ata-baz"
];
```

This is what I meant when I said you should add `x-systemd.wants=/dev/foo` to your file system options; I think it would be reasonable to detect those options and add them as orderings for the unlock service as well.
