From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: add guide for packaging shell scripts with dependencies
Date: Fri, 29 Mar 2024 19:34:08 +0000
Message-ID: <291667.c2027661016@nixpkgs.nixlore.dev>
In-Reply-To: <291667@nixpkgs.nixlore.dev>
References: <291667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291667#issuecomment-2027661016
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## Problem
> sometimes, a shell script (or rarely, another program that calls `system()`) depends on other executibles being in $PATH at runtime
> 
> nixpkgs should describe a standard way of patching these scripts

I agree this deserves a guide, but part of the problem with writing one is that there isn't "a" standard way to deal with this category of problem. Shell, in particular, is too messy for any existing approach to work if applied universally. An honest guide will have to give context on multiple approaches.

I may eventually write something here myself, but I also don't quite see it as my ~place since I develop one of the approaches here and can't be completely impartial. (That said, I have previously outlined the main approaches in a blog post: https://www.t-ravis.com/post/shell/no_look_no_leap_shell_with_nix/)

> hmm, that's nice, but it isn't really accessible to anyone who doesn't check that specific package, i checked a few other single file bash programs and none of them used them.
> 
> this should be documented in the [Build Helpers](https://nixos.org/manual/nixpkgs/stable/#part-builders) section of the nixpkgs manual

I think it's used in at least 20 packages at this point, but that doesn't invalidate your point. There are several reasons I haven't added it yet, but the most-direct is that I've been intentionally dodging some of the additional ~users that inevitably come with documenting resholve in the manual.

Some of the patterns resholve uses are still pretty provisional as we see how they work at scale and learn where the friction is. When most resholve usage is in Nixpkgs and repos run by myself or frequent nix/nixpkgs contributors, we can tack a new course with less pain and friction than we could if it were the default solution used in thousands of dotfile repos. 

Some of these patterns (mainly relating to "lore" and not strictly within resholve itself) are _not_ scaling well at the moment, so I'm not eager to pour gas on the fire until I can find the right amount of time/inspiration to find manageable approaches. Without many extra hands it's also helpful (for me, as a finite being) if resholve's usage doesn't grow faster than I can recover from some work-related burnout accrued during 2022-2023. It's also helpful if more of the pain-points get surfaced by community regulars who know where to find me and are more apt to research them and perhaps help fix them instead of just throwing work on my plate.

> Resholve looks like funny solution, but too hacky implementation.

@avnik Any specific complaint I can address?
