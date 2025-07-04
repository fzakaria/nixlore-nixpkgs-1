From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-darwin NixOS Test Driver VM with graphical interface hangs on network access
Date: Fri, 04 Jul 2025 02:55:16 +0000
Message-ID: <391833.c3034263709@nixpkgs.nixlore.dev>
In-Reply-To: <391833@nixpkgs.nixlore.dev>
References: <391833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391833#issuecomment-3034263709
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the same issue with NixOS VMs on macOS (`system.build.vm`) and the hanging occurs regardless of whether `virtualisation.graphics` is enabled or disabled.

For a workaround, I've discovered switching the netdev backend type from `user` to `vmnet-shared` fixes this issue, however this means you need to run the VMs as `root`.

```nix
virtualisation.vmVariant = {
  virtualisation.qemu.networkingOptions = lib.mkForce [
    "-device virtio-net-pci,netdev=user.0"
    ''-netdev vmnet-shared,id=user.0,"$QEMU_NET_OPTS"''
  ];
};
```
