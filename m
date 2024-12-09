From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Mon, 09 Dec 2024 09:34:58 +0000
Message-ID: <362481.c2527399648@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#issuecomment-2527399648
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danielbarter It doesn't make sense to me that setting the `label` before #361418 would have worked any different. With and without that PR, it should result in a line in `/etc/fstab` with a bogus `/dev/disk/by-label/root` device field.

The reason is [this line](https://github.com/r-vdp/nixpkgs/blob/9226d4e9ee551ff7db365937949711ccd96611b4/nixos/modules/tasks/filesystems.nix#L89), which sets the device to the filesystem name for filesystems in a list of special cases.

Before #361418, if a device was explicitly set, like it is for those special filesystems, the generated entry in fstab would simply use that device, even if a label was also set (which worked out well in this specific case of a tmpfs, but was surprising in the case of actual block devices); but after that PR, the label also sets the device, and with a higher priority, and so you get the behaviour described by @danielbarter.

We could add more special logic and for instance not set the device based on the label for these special filesystems, but I'm not sure if it's actually worth it, given that it also doesn't really make much sense to set a label for a tmpfs. I think the code is actually working as intended, if you specify a label, that means that you want to mount the filesystem that has that label (but for tmpfs that doesn't make sense).

With only #361418, for a tmpfs with a label set, the device would silently be set to the value derived from the label, overriding the "tmpfs" value, which could lead to runtime errors and is therefore not really ideal.

But with this current PR also merged, you will now get a type merge error:
```
error: The option `fileSystems."/foo".device' has conflicting definition values:
- In `/nix/store/shdkvn2jdspsqcy2gia7fr61q7paafms-nixpkgs-patched/nixos/modules/tasks/filesystems.nix': "/dev/disk/by-label/foo"
- In `/nix/store/shdkvn2jdspsqcy2gia7fr61q7paafms-nixpkgs-patched/nixos/modules/tasks/filesystems.nix': "tmpfs"
Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
which seems clear enough to me. I think it should be obvious that the first definition is coming from the label being set.

So I think we are probably good now.
