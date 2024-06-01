From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: add `--verbose` to build flags
Date: Sat, 01 Jun 2024 13:59:24 +0000
Message-ID: <312954.c2143458916@nixpkgs.nixlore.dev>
In-Reply-To: <312954@nixpkgs.nixlore.dev>
References: <312954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312954#issuecomment-2143458916
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to look at this :)

> 1. Slowing the build by cluttering the screen (or the log file attached to stdout/stderr);
>        
>  1. For each tool that uses Ninja
>  2. Potentially for every tool that uses CMake or Meson

I timed a few runs building systemd and can't find a noticeable difference in the build time.

In terms of storage in `/nix/var/log`, the difference for the compressed log of libinput is 7,3K vs. 4,9K. Not sure if that would be considered bad but it should generally compress pretty well I'd assume.
 
> 2. I am almost sure that screen output is problematic for build determinism

Not sure what you mean, if the command lines that are printed are not deterministic, the build likely also would not be. The log files will always be different anyway because ninja spawns processes concurrently according to `$NIX_BUILD_CORES` (as seen in `-j`) and their order of execution is not deterministic so at least the lines in the ninja output will always be in a different order.

> Which does not warrant forcing it as a default for everyone...

I do think it's nice to be able to inspect the exact compiler invocations for different packages without having to rebuild them myself. `nix log` makes that easy with Nix as well.

> > at least Debian and Fedora
> 
>     1. Both are not source-based distros; the user is not expected to build things at them. I would take them with a grain of salt.
>
>     2. The Debian example you provided do not force the verbose over everyone. (The Fedora one looks like it does.)
> 
> 
> Nice idea as an opt-in; but bad as forced-in.

Alright, I concede that it would be better to have it be optional. I would still argue for it being enabled by default, for better insights by default for little cost.

I like your PR better than mine anyway. :smile: The only thing is that @JohnRTitor actually already landed the change to `pkgs/by-name` on staging, which is why I pinged him originally. (I had a thinko, believing him to be a maintainer for ninja. Sorry about that btw, Masum :sweat_smile:).
