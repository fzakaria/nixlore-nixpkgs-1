From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 06 Nov 2024 12:58:21 +0000
Message-ID: <306767.c2459688767@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2459688767
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Atemu 

> If the copyright situation is in any way unclear, I'm sorry but I don't think we should have this software in Nixpkgs.

I know this is not an excuse, but there's already so many packages in legally gray area in Nixpkgs, many of which are even clearly and explicitly illegal (examples at the end if you are curious).

All those existing Nixpkgs expressions are not installed/enabled by default, like this one. The way I see it currently works in Nixpkgs is that the responsibility of downloading, building and installing is on the user.

The Nixpkgs infra is still free from copyrighted/patented/unregulated/illegal software.

AFAIK, there isn't a global policy forbidding those expressions, so the question can either be:
- why `perfect_dark` in particular should be rejected?
- or why isn't there a global policy rejecting all the others?

> If there's a hint of "this is likely not produced through legal means" (even in part), I'd rather err on the side of caution.

I think a more accurate description is "has not been produced through legally-proven-safe (as in court-tested) means". Similarly to game console emulation in general.

Even Wine/Proton, which has not been developed through clean room R-E, is also in this gray area, Microsoft might attack the project at any time, and NixOS builds and hosts this project's binaries. There's really so many other examples.

> Upstream should either clarify the legality of that situation or re-do the original work cleanly.

I'm pretty sure there's nothing they can do in particular.
Just like the emulation scene has been living in this gray area for decades, we won't know for sure until it is settled in court, for each country in the world.
  
> If they can convincingly assure us beyond a reasonable doubt that their code is legally produced such that there is no reasonable way to argue that we knowingly participated in copyright infringement, that'd be good enough for me personally.

I don't think they care about convincing people that their project is legally safe, they know they can't. They don't even mention anywhere this subject.

Neither did game console emulation and decompilation projects convinced other Nixpkgs devs "beyond a reasonable doubt that their code is legally produced such that there is no reasonable way to argue that we knowingly participated in copyright infringement".

> since Hydra won't redistribute it, it's probably fine

That was a euphemism on my part :)
I really think we are taking all the caution necessary. If we are not, dozen of other projects would need to be purged from Nixpkgs at least.

> The biggest threat here is not copyright directly but the DMCA. Nintentdo could force GH to take down the entire Nixpkgs repo if they can make it sound like this repo's purpose is at least in part to facilitate (in *their* view) violating their copyright. It's wild, fucked up and insane that this is at all possible without a judge signing off on it.

In Nixpkgs, we already have lots of things derived from Nintendo:
- many **dozens** of emulators for their consoles (RMG, mupen64plus, ryujinx, melonDS, cen64, zsnes, dolphin...)
- Decompiled games (like this PR):
  - sm64ex (Super Mario 64)
  - shipwright (Zelda: Ocarina of Time)
  - 2Ship2Harkinian (Zelda: Majora's Mask)

Importantly, when Nintendo DMCA'd `ryujinx` and `yuzu`, Nixpkgs wasn't affected, because again, nothing is hosted or built on NixOS infra.

And btw, Perfect Dark is owned by Microsoft, not Nintendo.

> Needless to say, we *really* don't want that to happen.

Who is "We" here? Many other contributors did already make it happen :/

> I think that'd be one step too evil even for Nintendo standards in this particular case but you never know with that company...

Fortunately, it's not owned by Nintendo, and again, even when they did DCMA'd `yuzu` and `ruyjinx`, Nixpkgs wasn't affected.

I really think we are far, far from any reasonable risks.

> I know it must feel like hell has frozen over a couple times but it's not uncommon for patches to be sent to the nouveau mailing list from @[nvidia.com](http://nvidia.com/) these days...

Yeah, and they open sourced the kernel part of their driver!

But hell didn't freeze over because nothing of value was open sourced, they just moved all the proprietary driver code to the on-board GSP (GPU system processor, a RISC-V CPU).

The open source driver is basically just a shim to the real driver now running directly on the GPU...

And this GSP only runs signed code, so the situation is actually even worse than before :/

### A few examples of things already in Nixpkgs that in gray area or plainly illegal

- All the emulators: Too many to mention. Very similarly to decompilation projects, it's also a precise transcription from one language to another (circuit logic/verilog => C). This has never been clearly settled in court. It's been many decades already.
- All the decompiled projects: sm64ex (Super Mario 64), shipwright (Zelda: Ocarina of Time), 2Ship2Harkinian (Zelda: Majora's Mask), SDLPop (Prince of Persia)...
- `boot.zfs.removeLinuxDRM`: clearly breaks the kernel's GPL and therefor illegal
- `networking.wireless.athUserRegulatoryDomain`: builds a driver not enforcing radio regulations, extremely illegal.
- mesa's `enablePatentEncumberedCodecs`, which is enabled by default: Illegal where software patents are a thing.

That's only what I happen to know without doing any research, I'm sure there's a lot more.
