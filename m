From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF `passthru.firmware`: MMIO emulation failed
Date: Mon, 13 Jan 2025 13:44:15 +0000
Message-ID: <373416.c2587143028@nixpkgs.nixlore.dev>
In-Reply-To: <373416@nixpkgs.nixlore.dev>
References: <373416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373416#issuecomment-2587143028
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ckgxrg-salt: Please add the following line to your `xl.cfg` and try running the domain again:
> 
> ```toml
> bios_path_override = '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-OVMF-VERSION-fd/FV/OVMF.fd'
> ```
> 
> (Naturally, it should point to a valid store path. The important part is the `OVMF.fd` at the end.)

Still no good, the guest keeps rebooting infinitely
But strangely this time even `xl dmesg` gives totally no output
I can see something is indeed trying to boot up as `dmesg` shows there are connections to the network bridge

In previous attempt guest state shown by `xl top` looks like this:
sp -> p -> sp ... -> nothing -> the guest disappears and reappears after a while
And this time:
r -> nothing -> r -> nothing ...

I've tried to use the method provided by Xen website `https://wiki.xenproject.org/wiki/OVMF` but sadly the log file is empty

However the MMIO emulation failed indeed disappeared
