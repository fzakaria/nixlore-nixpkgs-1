From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Fri, 08 Dec 2023 15:33:35 +0000
Message-ID: <270558.c1847391966@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1847391966
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, simple example: 24k with master and staging-next, one full build per second = over 13 hours.
> 
> > 24000*2/3600

I'd just like to know whether the one build/s metric was just for the emacsPackages or whether it was for the entire 40k builds that included 16k non-emacs packages. I'm asking because I'd expect those to take 10-100x as long as your typical emacs package would, thus massively skewing the average.  
For example, if it took 3h to build all 24k emacsPackages and 10h to build the 16k other rebuilds, that'd still be 13h in total but the cause wouldn't really be the emacsPackages in that hypothetical scenario.

I find it kind of hard to believe that, with all its parallelism, the entire build farm takes about as long to build four platforms as my dog slow NAS CPU needs to build one platform.  
Since separate platforms are parallel to build by definition, that must mean that one platform must have been progressing at the speed of a 10W Celeron. That doesn't seem right to me.

***

@ckiee I'd recommend you to contribute to the discussion on the new PR.
