From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Tue, 05 Aug 2025 19:57:02 +0000
Message-ID: <347275.c3156453022@nixpkgs.nixlore.dev>
In-Reply-To: <347275@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#issuecomment-3156453022
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, there is a issue where large disks sizes are stuck here:
```
[spiderunderurbed@daspidercave:~/nixnuc/nixmoxer]$ nixos-rebuild build-image --image-variant raw --flake .#myvm
building the system configuration...
warning: Git tree '/home/spiderunderurbed/nixnuc/nixmoxer' is dirty
warning: Git tree '/home/spiderunderurbed/nixnuc/nixmoxer' is dirty
evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
[1/11/12 built, 0.0 MiB DL] building nixos-disk-image: [    2.253672] random: crng init done
```
is there any way to pass any override to the vm or process thats building the vm? there are some qemu flags that could stop it for being stuck at:
`random: crng init done` for so long
its 100gbs but im sure some optimization can be done via flags, or some config option.
