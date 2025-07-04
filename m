From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Fri, 04 Jul 2025 16:56:47 +0000
Message-ID: <420888.c3036881485@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3036881485
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tools to interact with the bootloader from elsewhere.

I've looked at the tools and I don't think they're applicable to nixpkgs/nixos. Nixos-apple-silicon doesn't use them and they are no instructions or documentation for using them, it's very easy to not realize they even exist.  I personally have no understanding of what they do or how to use them. (edit: and I don't think they should be kept just because it existed before for nixos-apple-silicon users)

~~For cross-comp, I set `meta.platforms` to `"aarch64-linux"` since we can just have hydra cache m1n1, cross comp afaik requires compiling a Rust compiler target (what `stdenvOpts` variable was doing) and feels like more just a necessity since nixos-apple-silicon doesn't have its own cache (it only just started having CI for creating an iso from GitHub releases) and so cross-compilation was a practical and historical necessity. I think cross-comp can be added back in, but it's not necessary for nixos-apple-silicon users (who just need `$out/lib/m1n1/m1n1.bin` in asahi uboot).~~

I agree to setting this as a draft for now. 

### Related
It would be nice to have more user input on users of nixos on apple silicon. Maybe the right approach now is to try to get a Fedora SIG-like structure going? If we want to see what interfaces users would want we need more users themselves to comment on it. 

> https://asahilinux.org/docs/alt/policy/
>  
> Your project to implement Apple Silicon support in your distro of choice must be directly supported - or otherwise acknowledged - by your distro's official maintainers. This may vary depending on your distro's policy and organisational structure, however typically this will take the form of an official taskforce/group endorsed by the distro, e.g. the [Fedora Asahi SIG](https://fedoraproject.org/wiki/SIGs/Asahi), [Gentoo Asahi Project](https://wiki.gentoo.org/wiki/Project:Asahi), or Debian's [Team Bananas](https://wiki.debian.org/Teams/Bananas).


We should propose the creation of an Asahi topic room in matrix (https://wiki.nixos.org/wiki/MatrixRooms). Things like having an Asahi team from `teams.nix` may also be good to steward over all the asahi-related packaging efforts and invite more asahi nix users into the fold.

#### Edit:
@flokli 

If you want full disclosure on the reason why I'm upstreaming these packages: my intended end-goal is to see the upstreaming of *everything* in nix-community/nixos-apple-silicon proper (bootstrap installer, kernel, hardware options) into nixpkgs, eventually, nix-community/nixos-apple-silicon would just be documentation rather than a flake input (or be an experimental/opinionated flake input which has things like tooling programs that imho most users won't interact with).

This would allow us to have NixOS stable releases for Asahi hardware as currently nixos-apple-silicon users are on the unstable branch of nixpkgs and using stable nixos is not supported/not documented. I don't think as it stands currently we would qualify as an alternative distribution in the same level as fedora asahi remix if we don't aggressively pursue upstreaming.

TL;DR: I'm not interested in contributing/maintaining to nix-community/nixos-apple-silicon *long-term* and in my opinion, moving everything into nixpkgs will be very beneficial in the long run.
