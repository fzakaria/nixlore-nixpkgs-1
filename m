From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sun, 08 Dec 2024 18:08:41 +0000
Message-ID: <362481.c2526296573@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#issuecomment-2526296573
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you elaborate? What do you mean by temp filesystems?

@r-vdp: Yah, i have a nixos config with the following filesystem:

```
  fileSystems."/" = {
    label = "root";
    fsType = "tmpfs";
    options = [ "size=4G" ];
  };
```

if I build an image from master, system fails to boot, waiting for `/dev/disk/by-label/root` to appear. If I revert `9226d4e`, system boots.

Removing the label fixes the issue and allows my image to boot again when built from master:

```
  fileSystems."/" = {
    fsType = "tmpfs";
    options = [ "size=4G" ];
  };
```

> Setting the label while the device is also set did absolutely nothing before either, so I don't see how this can break something? 

I wasn't setting the device. This was being set elsewhere. Before `9226d4e`, the filesystem evaluated to

```
{
  autoFormat = false;
  autoResize = false;
  depends = [ ... ];
  device = "tmpfs";
  encrypted = { ... };
  formatOptions = null;
  fsType = "tmpfs";
  label = "root";
  mountPoint = "/";
  neededForBoot = false;
  noCheck = false;
  options = [ ... ];
  overlay = { ... };
  stratis = { ... };
}
```

after `9226d4e`, it evaluates to

```
{
  autoFormat = false;
  autoResize = false;
  depends = [ ... ];
  device = "/dev/disk/by-label/root";
  encrypted = { ... };
  formatOptions = null;
  fsType = "tmpfs";
  label = "root";
  mountPoint = "/";
  neededForBoot = false;
  noCheck = false;
  options = [ ... ];
  overlay = { ... };
  stratis = { ... };
}
```

I think the correct thing to do here is just not let labels be set for temp filesystems. I was doing this inadvertently, but after reading about it, it seems temp filesystems don't have labels.
