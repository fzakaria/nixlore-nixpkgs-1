From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hostname being set too late during bootup causes mismatching log metadata.
Date: Tue, 11 Jun 2024 19:27:07 +0000
Message-ID: <318907.c2161462544@nixpkgs.nixlore.dev>
In-Reply-To: <318907@nixpkgs.nixlore.dev>
References: <318907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318907#issuecomment-2161462544
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the main reason was to have the initrds be more substitutable between different hosts as this would be a difference between all of them (when having different systems with only different hostnames).

> set `systemd.hostname` on the kernel cmdline

It seems this is the best choice then, but maybe also

> adding the `hostname=` kernel parameter

as that's more standard and picked up even earlier in the boot process. Unless you're running an old kernel though. ([<5.19?](https://www.phoronix.com/news/Linux-Kernel-Hostname-Set))
We could just set both.
