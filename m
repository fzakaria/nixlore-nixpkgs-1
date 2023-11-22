From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Support setting machineId
Date: Wed, 22 Nov 2023 08:23:03 +0000
Message-ID: <268995.r1743803734@nixpkgs.nixlore.dev>
In-Reply-To: <268995@nixpkgs.nixlore.dev>
References: <268995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268995#pullrequestreview-1743803734
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> > Having a static value part of your system config is only a big footgun, having two machines with the same UUID. I don't think we should introduce this as a config option.
> 
> I don't see how it's more of a footgun than the plethora of extent options for setting a MAC address (worse, those have the potential for breaking the entire LAN the devices sit on) but I won't insist either; close as “won't fix” if the maintainers do not wish to provide such an option.

The machine-id is even more considered state:

> The machine ID is usually generated from a random source during system installation or first boot and stays constant for all subsequent boots. 

Pease pass it in externally where you have to keep it static across reboots, but can't keep state that state on the machine (for example netboot scenarios by appending via kernel cmdline), use it as state wherever you can (impermanence setups), and only resort to setting the kernel cmdline via NixOS options where you can't do otherwise. I don't think there should be a NixOS config option for this.
