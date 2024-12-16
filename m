From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: WakeOnLan dependency on systemd.network is not clear to users
Date: Mon, 16 Dec 2024 21:32:43 +0000
Message-ID: <323956.c2546846218@nixpkgs.nixlore.dev>
In-Reply-To: <323956@nixpkgs.nixlore.dev>
References: <323956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323956#issuecomment-2546846218
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it does not require `systemd-networkd` (at least not by design).

> If not `systemd-networkd` what else reads [`/etc/systemd/network/40-eth0.link`](https://github.com/NixOS/nixpkgs/blob/a781ff33ae258bbcfd4ed6e673860c3e923bf2cc/nixos/modules/tasks/network-interfaces.nix#L1438-L1445)?

The answer is in `systemd.link(5)`:

> A plain ini-style text file that encodes configuration for matching network devices, used by systemd-udevd(8) and in particular its net_setup_link builtin.

We have systemd-udevd even when systemd-networkd is not enabled. This is why the wake-on-LAN implementation is shared by the scripted and networkd backends.

If it isn't working, that's a bug we should track. Unless someone recently (and deliberately) removed scripted backend support for wake-on-LAN, this isn't a documentation problem and we can close this issue.
