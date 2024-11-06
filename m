From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 06 Nov 2024 01:02:50 +0000
Message-ID: <306767.r2417060901@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#pullrequestreview-2417060901
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's 100% NOT clean-room reverse engineered because the original decompilation project (https://github.com/n64decomp/perfect_dark) goal was to be able to recreate from source (C code) the ROM binary exactly, byte for byte.
> 
> So basically, they extracted all the MIPS assembly functions and guessed what was the original C code (using IDA, ghidra, or LLMs ...).
> 
> How legal is it? I'm pretty sure no legal precedent has been settled in court, so it's very much gray area. Some people say there are reasons to believe it's legal, but I don't remember the details and it's only speculations.
> 
> This is why I decided to mark the project as "unfree" even though the author says the code is MIT. I think it's far from obvious that the code can be MIT.

If the copyright situation is in any way unclear, I'm sorry but I don't think we should have this software in Nixpkgs.

If there's a hint of "this is likely not produced through legal means" (even in part), I'd rather err on the side of caution.

Upstream should either clarify the legality of that situation or re-do the original work cleanly.  
If they can convincingly assure us beyond a reasonable doubt that their code is legally produced such that there is no reasonable way to argue that we knowingly participated in copyright infringement, that'd be good enough for me personally.

> since Hydra won't redistribute it, it's probably fine

The biggest threat here is not copyright directly but the DMCA. Nintentdo could force GH to take down the entire Nixpkgs repo if they can make it sound like this repo's purpose is at least in part to facilitate (in *their* view) violating their copyright. It's wild, fucked up and insane that this is at all possible without a judge signing off on it.

Needless to say, we *really* don't want that to happen.

I think that'd be one step too evil even for Nintendo standards in this particular case but you never know with that company...

***

> The important point is that the nouveau developers must _never ever_ directly see the machine code or assembly of the Nvidia binaries.

I know it must feel like hell has frozen over a couple times but it's not uncommon for patches to be sent to the nouveau mailing list from @nvidia.com these days...
