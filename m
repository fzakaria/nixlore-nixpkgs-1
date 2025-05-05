From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.k3s: There is no way of uninstalling, breaking reproducibility
Date: Mon, 05 May 2025 02:44:50 +0000
Message-ID: <404216.c2849774824@nixpkgs.nixlore.dev>
In-Reply-To: <404216@nixpkgs.nixlore.dev>
References: <404216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404216#issuecomment-2849774824
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, though I don't totally agree with it. I do think `k3s` is worse to cleanup than most modules (leaving behind iptables rules, files, etc, usually requiring a reboot after disabling it to make sure all that's gone), but I don't think it's a "reproducibility" issue as reproducibility is usually talked about, nor do I think it's that different from other modules.

Reproducibility, in the context of nixos, is _usually_ about build reproducibility, which isn't related to runtime data.

If your definition of reproducibility includes "each `nixos-rebuild switch` will produce the same root filesystem, including /var", that would also mean that each time you change any part of your nixos configuration, we would have to delete all k3s data, which I don't think anyone expects, right?

> every other module, disabling it makes it such that it was never installed. [..] leaves non-store non-GC "garbage" left behind

I don't think there's a general promise of that in NixOS, and most packages don't follow that afaict.

For example, just taking a few paths on my own system, none of the following modules delete all their state:

* `services.postgresql.enable` leaves behind `/var/lib/postgresql`
* `services.fwupd.enable` leaves behind `/var/lib/fwupd`
* `services.bind.enable` leaves behind [`/etc/bind/rndc.key`](https://github.com/NixOS/nixpkgs/blob/374b5fab08713e4d0221a0e082f5c12e47bc9080/nixos/modules/services/networking/bind.nix#L292)

I could keep going, if you grep `/var/lib` in the `nixos` folder, there's a lot of modules that write data there, and I don't know of any that actively delete their data on being disabled.

My personal expectation, for things like postgres, is that `enable = false` _doesn't_ delete that data, and if I want to have properly immutable infrastructure, I have to do something like the [Erase your Darlings](https://grahamc.com/blog/erase-your-darlings/) post describes.

I'm curious:

1. Do you know any modules that actually do delete their `/var/lib/` data which we should follow? Or that have a `clean = true` option?
2. Is there a specific breakage you ran into which felt worse for k3s than other services?
