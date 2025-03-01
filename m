From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.nifty8: 8.5.4 -> 8.5.6
Date: Sat, 01 Mar 2025 13:01:13 +0000
Message-ID: <386061.c2692193347@nixpkgs.nixlore.dev>
In-Reply-To: <386061@nixpkgs.nixlore.dev>
References: <386061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386061#issuecomment-2692193347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @GaetanLepage,
> 
> thank you so much for your patches. Highly appreciated that you put time into this. `nifty8` actually consists out of two pretty separate packages: one backed by `numpy` and one backed by `jax` (called `nifty8.re`). The part backed by `jax` is somewhat unstable and currently does not work with the latest `jax` version.
> 
> Upstream is working on that but I do not know how long it will take for them (see parts of the discussion here https://gitlab.mpcdf.mpg.de/ift/nifty/-/issues/414).
> 
> For us here at nixpkgs I see the following options:
> 
>     * Remove `nifty.re` from both the codebase (`rm -r src/re`) and the test suite (`rm -r test/test_re`) and remove the jax dependency. Add everything back in when the issue is fixed upstream.
> 
>     * Remove all `nifty.re` tests but leave the `nifty.re` sources in.
> 
> 
> I have a preference for the first solution because I do not feel comfortable distributing `nifty.re` via `nixpkgs` when the tests are failing.
> 
> What do you think?
> 
> Thank you so much for your work on nixpkgs, @GaetanLepage :)

Thank you very much for this context.
I agree: let's go for option 1.
I reworked the PR and cleaned the git history. Can you have another look please?
