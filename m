From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus containers nor VMs have networking
Date: Tue, 21 May 2024 11:21:18 +0000
Message-ID: <312229.c2122408220@nixpkgs.nixlore.dev>
In-Reply-To: <312229@nixpkgs.nixlore.dev>
References: <312229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312229#issuecomment-2122408220
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you add your incus network interface (eg `incusbr0`) to `networking.firewall.trustedInterfaces` ? If not the dhcp requests are likely being blocked by the host firewall.

VMs don’t use the eth0 naming, so the wireless interface is probably the enp6s0.
