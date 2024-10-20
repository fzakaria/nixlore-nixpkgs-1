From: "SeerLite" <SeerLite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hibernation not being automatic using a swap file
Date: Sun, 20 Oct 2024 13:45:39 +0000
Message-ID: <276374.c2424969126@nixpkgs.nixlore.dev>
In-Reply-To: <276374@nixpkgs.nixlore.dev>
References: <276374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276374#issuecomment-2424969126
X-GitHub-Login: SeerLite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested automatic hibernation by just using
```nix
swapDevices = [
  { device = "/var/swapfile"; size = 16 * 1024; }
];
boot.initrd.systemd.enable = true;
```
on stable NixOS 24.05, since #282022 has been merged and it works too. Not sure how the configuration API should look like to make this more intuitive to use. Maybe alias `boot.initrd.systemd.enable` as something hibernation/swap-related?
