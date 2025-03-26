From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: use older tbb version on macOS
Date: Wed, 26 Mar 2025 18:19:26 +0000
Message-ID: <393048.c2755381402@nixpkgs.nixlore.dev>
In-Reply-To: <393048@nixpkgs.nixlore.dev>
References: <393048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393048#issuecomment-2755381402
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It is very reproducible when switching nixpkgs in the nix flake. It breaks the test suite:
> 
> Thanks for the additional info. I will try to reproduce this locally.
> 
> Can you confirm that if you only create the override for `tbb_2022_0` like I described that it does work?

Do you mean on top of your open pull request (https://github.com/NixOS/nix/pull/12676)? if I applied to my unstable-nixpkgs branch, it has no effect. I also tried your pull request with the same result.

> 
> I suspect what is happening is not due to an issue with `tbb_2022_0` itself (since it works locally and works upstream on BLAKE3 CI) but some sort of configuration or linking issue that is only being triggered through `master` nixpkgs.

Yes. If I apply this commit here, even is fixed again.

> 
> In [this comment](https://github.com/NixOS/nixpkgs/pull/393048#issuecomment-2753460054) you mention this detail:
> 
> > I added some patches that I needed to get this build with current nixpkgs unstable. However I think we are currently ending up with two tbb versions somehow?
> 
> Can you elaborate on the part about there being two versions of tbb?

I am not so sure, but I saw the old tbb version at some point in the stack trace. Haven't checked yet where it's injected.

> 
> If in fact there are multiple versions of tbb (or even maybe multiple separate copies of the same version) being linked somewhere along the way for `nix`, that could potentially cause a problem like this.
> 
> That could lead to multiple separate tbb schedulers involved during execution with unexpected results.
> 
> The solution may be to statically link tbb: [uxlfoundation/oneTBB#297](https://github.com/uxlfoundation/oneTBB/issues/297)
> 
> I believe this should be possible by setting `BUILD_SHARED_LIBS=OFF` as an extra CMake option to `libblake3`, which should propagate to the `tbb` dependency.
> 
> Can you give that a try and see if makes a difference?
> 
> The downside to statically linking `tbb` is that it's usually not recommended to do this for libraries because of the possibility of duplicate schedulers again (if a consuming library or program also uses `tbb`). For an executable that's not an issue, and is what `mold` does.
