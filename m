From: "Jatsekku" <Jatsekku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation: changing virtualisation.libvirt.hooks.qemu and switching generation doesn't update symlinks
Date: Thu, 08 Oct 2026 11:32:27 +0000
Message-ID: <377609.c6058920844@nixpkgs.nixlore.dev>
In-Reply-To: <377609@nixpkgs.nixlore.dev>
References: <377609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377609#issuecomment-6058920844
X-GitHub-Login: Jatsekku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug is still there. It can be solved by setting `RemainAfterExit = true`.

In my config, I set it externally:
```nix
systemd.services.libvirtd-config.serviceConfig.RemainAfterExit = true;
```

It still requires manual restart of libvirtd-config.service (or reboot) on the first shot:
```shell
sudo systemctl start libvirtd-config.service
```
but after that it works without rebooting.
It's related due to fact that systemd won't reset oneshot service when it's marked inactive.
Setting `RemainAfterExit=true` marks service as `active (exited)` so any changes will trigger the restart from now on.

IMO it should be directly fixed in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/libvirtd.nix#L524
