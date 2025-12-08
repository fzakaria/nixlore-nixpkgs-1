From: "seb26" <seb26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emergency mode needs to provide network access
Date: Mon, 08 Dec 2025 18:37:18 +0000
Message-ID: <295773.c3628512227@nixpkgs.nixlore.dev>
In-Reply-To: <295773@nixpkgs.nixlore.dev>
References: <295773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295773#issuecomment-3628512227
X-GitHub-Login: seb26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite disappointing when you make a remote change to a nixos system, but then during `nixos-rebuild switch` and the first reboot, it fails for a reason unknown at that time, and I can't reach it without KVM or physical access. 

In these situations there are no clues during any of those earlier processes, such as during `nixos-rebuild build` or lint/validation, because of the nature of whatever the issue is.

In my case a zfs disk is blocking boot and it forces nixos into emergency mode.

(I am fairly certain that any other OS would just continue to boot... And of course there are systemd options to avoid the mount blocking... but still the point remains, unexpected blocking issues...)

Once in emergency mode I can access a root shell to repair, where `ip link set up` and `ip addr add` are available to use.

Which suggests that the emergency mode is capable of networking... Or at least the repair shell is...

And good thing too, because if I make a change to /etc/nixos/*.nix in order to attempt resolution, a subsequent `nixos-rebuild build` may request HTTP packages from nixos.org!!

I just wish that either:

- the OS would continue to boot (but I think that's out of the scope of this) and implement the configuration's networking
- the OS had an opinionated option to request DHCP when inside emergency mode
