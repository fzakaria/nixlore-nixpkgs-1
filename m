From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest nixos unstable fails to build udev-rules
Date: Sun, 20 Oct 2024 09:59:29 +0000
Message-ID: <349975.c2424797716@nixpkgs.nixlore.dev>
In-Reply-To: <349975@nixpkgs.nixlore.dev>
References: <349975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349975#issuecomment-2424797716
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried building this from the flake in your github profile but I couldn't reproduce it. I had to bump the nixpkgs input to unstable (it's on 20.09 in your flake??), and then I built `nixosConfigurations.naunau.config.environment.etc."udev/rules.d".source`, which succeeded.
> 
> Could you point me to a branch where you encounter this issue?

It happens on main branch, in the latest commit. I encountered this problem when I updated my flakes with `nix flake update`. The previous commit works and doesn't trigger this error.

I'm still a bit suspicious could this be my file system, which is bcachefs. I've had similar errors with earlier kernel versions, and I did the following steps before filing this issue:

1. Reboot to bootloader
2. Enter kernel parameter `boot.debug1devices`
3. Mount bcachefs with `mount -t bcachefs -o fsck -o fix_errors /dev/nvme0n1p2:/dev/nvme1n1p2 /mnt`
4. Unmount
5. Restart to the system

These all ran fine, fsck found no errors. The next step is to verify nix-store contents:

`sudo nix-store --repair --verify --check-contents`

Which ran fine, and found no errors.

I wonder could this still be a corruption in the nix store, or something in the derivation that is broken for this exact machine.
