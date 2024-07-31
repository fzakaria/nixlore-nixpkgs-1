From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 18:41:40 +0000
Message-ID: <330747.c2261176043@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261176043
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I pulled `nixpkgs` master and am running the command you ran. Is there a way to skip the huge amount of time spent in
> 
> ```
> building python3.12-twisted-24.3.0 (installCheckPhase):
> ```
> 
> (and similar for a few other packages)? I have been waiting for ~20 mins already trying to build off of master...

You cannot skip tests. Or else, how are you going to know if you are breaking something?
In fact, you also have to test downstream using `nixpkgs-review`.

If you are building something, it wasn't built before, or if it was built, the cache is no longer available. If a package isn't reproducible, there is a problem in that package that needs to be fixed.

If your host can't handle builds, you can use any remote builder service or delegate to any other host or cluster you have. For example: https://nixbuild.net/

Cache can speed up builds: https://www.cachix.org/

Nix is very flexible. But you have to build/cache somewhere. The question is only where.

I suggest, you learn about [remote building and distributed builds](https://nix.dev/manual/nix/2.18/advanced-topics/distributed-builds) with Nix. This can speed up builds.

Reviewers have to build and wait for builds also and check for far more things than you'd usually do yourself. Since they assume responsibility for your code and [commiters] are obliged to fix any breakage it causes. Any shortcut that pushes work into reviewers/commiters is counter-productive, since reviewers/committers are a greater bottleneck, instead of reviewing a correct PR and merging it ASAP, you'd only receive delayed feedback for avoidable problems and have to go through more delays before having your code merged. So, I suggest, you to not take shortcuts and test things properly to avoid wasting everyone's time.
