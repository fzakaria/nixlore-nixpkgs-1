From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: fix build when doCheck = false
Date: Fri, 18 Oct 2024 17:59:23 +0000
Message-ID: <275867.c2422974327@nixpkgs.nixlore.dev>
In-Reply-To: <275867@nixpkgs.nixlore.dev>
References: <275867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275867#issuecomment-2422974327
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Right, this should work but I am still not sure why we would want this.
> 
> There are at least two good reasons:
> 
> 1. `xdg-desktop-portal`'s tests are unreliable (search for "timeout" inside the `tests/` directory and you will find dozens of matches).
> 
> Any test with a timeout is _guaranteed_ to fail if the build machine's load is high enough (which is what happened in my case) or if the machine is slow enough (e.g. when running under an emulator for a different architecture).
> 
> Such test failures have nothing to do with the code that is being tested, the problem is in the tests themselves.
> 
> 2. Cross-compilation disables `doCheck`.

I've run into very similar issues myself for large-scale PRs (see #342961 and its history :p), and I think it would honestly be worth considering this a more prevalent issue in Nixpkgs. A lot of builds fail on Hydra constantly for this exact reason as seen in [#staging:nixos.org](https://matrix.to/#/#staging:nixos.org). We need a more standardized resolution to these types of problems, as disabling tests/increasing timeouts isn't a good all-cases fix.
