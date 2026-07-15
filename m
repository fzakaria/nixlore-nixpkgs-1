From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Wed, 15 Jul 2026 09:31:59 +0000
Message-ID: <287308.c4979070472@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-4979070472
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm apparently now also opposing the frontend.

Are we still agreeing that people should be able to run different network config stacks? 

> > In my experience this can layer nicely if we don't overcomplicate it.
> 
> And this is the part that requires not only proper design but also active gatekeepers, that block requests that go overboard.

Yeah, giving that set of options an explicit mission would be helpful there - which will require some people to come up with a better definition and maybe some retrospective on how it appeared initially.

> ```
> ❯ rg networking.interfaces nixos/modules/ -l
> nixos/modules/tasks/network-interfaces-systemd.nix
> nixos/modules/tasks/network-interfaces.nix
> nixos/modules/tasks/network-interfaces-scripted.nix
> nixos/modules/hardware/facter/networking/default.nix
> nixos/modules/system/boot/initrd-network.nix
> nixos/modules/virtualisation/google-compute-config.nix
> nixos/modules/virtualisation/nixos-containers.nix
> nixos/modules/rename.nix
> nixos/modules/services/networking/tayga.nix
> nixos/modules/services/security/hologram-agent.nix
> nixos/modules/services/networking/yggdrasil.md
> nixos/modules/services/networking/dhcpcd.nix
> nixos/modules/virtualisation/virtualbox-host.nix
> ```
> 
> I don't think that is _many_ modules.

Now this is more interesting. If the general idea is that you CAN run different networking stacks on NixOS, then looking at the backreferences will be interesting. If we do not have a frontend, then basically all back-references to any specific
implementations will lead to fraction and or make alternative stacks completely unviable.

(We could put an inversion of control thing there and instead of making it a frontend one could imagine the different stacks providing values that can be depended upon by others, but that's for read-dependencies, not write-dependencies.)
