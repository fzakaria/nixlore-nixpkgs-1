From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.composable_kernel: make more parts big-parallel
Date: Fri, 18 Apr 2025 15:54:52 +0000
Message-ID: <399756.c2815690177@nixpkgs.nixlore.dev>
In-Reply-To: <399756@nixpkgs.nixlore.dev>
References: <399756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399756#issuecomment-2815690177
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, it was supposed to be to a link to a specific conversation. Here's an excerpt.

@mweinelt:  
looks like you didn't set the composable kernel packages to big-parallel after all? https://hydra.nixos.org/build/294295249

@LunNova:  
https://hydra.nixos.org/build/294295249/nixlog/26 _mha was on a 24 core machine so I think that part worked? Do more of the parts need set to big-parallel?

@vcunat:  
The machines have more cores, but you get -j based on the big-parallel flag.
Without the flag you only get 2 typically (on current [hydra.nixos.org](http://hydra.nixos.org/)).
You can see on that linked page (another tab): https://hydra.nixos.org/build/294295249#tabs-buildsteps
that some of the builds took several hours, so those are probably candidate.
[Hydra - Build 294295249 of job nixpkgs:staging-next:rocmPackages_6.miopen.x86_64-linux](https://hydra.nixos.org/build/294295249#tabs-buildsteps)
Build 294295249 of job nixpkgs : staging-next : rocmPackages_6.miopen.x86_64-linux Actions Reproduce locally Summary Details Inputs Build Steps Build Dependencies
(I assume they do parallelize well.)
