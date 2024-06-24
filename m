From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Mon, 24 Jun 2024 21:31:06 +0000
Message-ID: <322022.c2187442715@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2187442715
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an issue with `systemd-resolved`. I don't know how to fix it, but disabling `resolved` should fix the repro. I suspect there is no problem with the NSS module; `systemd-resolved` has all kinds of unusual behaviors and is known to have trouble with bare single-label domains among other things.

edit: This message is a bit confused (see next reply) but for posterity sake the problems I am referring to here (which might be relevant for trying to make a similar thing work in a pure `systemd-resolved` setup) are [documented on the Arch wiki](https://wiki.archlinux.org/title/systemd-resolved#troubleshooting); long story short, it _may_ be necessary to set `ResolveUnicastSingleLabel=yes` and disable LLMNR for `systemd-resolved` to properly resolve a bare single-label domain like `debian11`.
