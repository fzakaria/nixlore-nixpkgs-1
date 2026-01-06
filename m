From: "xdevs23" <xdevs23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb build requires a lot more memory than before
Date: Tue, 06 Jan 2026 23:47:43 +0000
Message-ID: <305015.c3716757333@nixpkgs.nixlore.dev>
In-Reply-To: <305015@nixpkgs.nixlore.dev>
References: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015#issuecomment-3716757333
X-GitHub-Login: xdevs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing high amount of memory use, along very long build times even on an 8C/16T CPU at 100% use.

> Any solution? My local network Unifi controller is _quite_ underpowered (4 cores, 8GB RAM, 64GB SSD, bare-metal). It seems unlikely that it would be able to build mongodb by itself - the last attempt ran out of disk space, and was OOM-killed before that.
>
> How would I go about building it on a more powerful, same architecture, same nixOS version system, and re-using the binaries?
>
> I have a flake-based setup for all my machines, and one of my machines has 64GB RAM, 2TB SSD, and has no problem building Mongo.

You can use --target-host if SSH is enabled:
```
nixos-rebuild --flake .#<hostname> --target-host <user>@<host> --sudo --ask-sudo-password switch
```
Otherwise you might want to explore A/B updates via systemd-sysupdate.
