From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Support setting machineId
Date: Tue, 21 Nov 2023 19:58:34 +0000
Message-ID: <268995.c1821594065@nixpkgs.nixlore.dev>
In-Reply-To: <268995@nixpkgs.nixlore.dev>
References: <268995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268995#issuecomment-1821594065
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I set it through cmdline in the first place was so distinct machines with otherwise-identical config share more drvs (which is somewhat helpful in network-boot contexts etc.)

In the netboot scenario, can't you set / extend the kernel cmdline independently of the system closure? 

That's what I used to do, in cases where I wanted to pass along the ipxe machine UUID to systemd. Similar things were also suggested to people asking for this to be added into CoreOS:
https://github.com/coreos/bugs/issues/2166

> Are “impermanent” / root-on-tmpfs systems such a special usecase?

If you don't want to have a new machine UUID on such systems, simply exclude this file from being wiped on every reboot.

Having a static value part of your system config is only a big footgun, having two machines with the same UUID. I don't think we should introduce this as a config option.
