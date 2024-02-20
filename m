From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] rocmPackages_6: init at 6.0.2(?)
Date: Tue, 20 Feb 2024 21:00:44 +0000
Message-ID: <289187.c1955090230@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187#issuecomment-1955090230
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think to address this on your branch it would make sense to rebase your work onto a some state of master where all the dependencies of ROCm properly build.
> 
> Happy, to do a rebase. I can possibly find the last version that libjpeg-turbo built on, but not sure if there is any reasonable way to find a version that builds all dependents?

You can just use the commit that I started my branch on for the rebase. That's `f459aeeb8d1fa5930e183d0ff40ebfdaa5ffacc6`.
I don't know a good way to 'compute' that, but usually a lot of things break with big merges and then recover over time.
So you can look at how much of nixpkgs actually builds on hydra over time and pick one of the peaks, and there will be a good chance that all of the upstream dependencies are going to build. In this case I was just luckier than you.

> 
> > I would like to have one of our branches in a state where everything builds, but it's a pain to test this since I only have 64 GB of RAM on my primary machine right now.
> 
> By everything, do you mean everything everything? Or all dependents? I have ~190GBs locally, so could possibly leave something running overnight.

`nixpkgs-review` builds packages you touched and every other package that they have a downstream effect on.
The downstream stuff for ROCm is basically nothing, unless you look into setting `config.rocmSupport = true;` for `nixpkgs-review`. I have not looked into that.
> 
> > Maybe it makes sense to move this out of the draft stage or do whatever else is required so that hydra can try building it
> 
> Sounds like I should move this out of draft after I find a rebase target? Sounds good to me.

Yes it you think that everything that's supposed to work is working you can move it out of draft, which signals to people that it's ready to take a look. I don't actually know if this will trigger some infra to actually build it, or if we have to @ a bot for that. I have never worked on a PR that requires so much compute to build before, so I never had to rely on having build results visible online.
