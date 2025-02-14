From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] bundler: 2.5.22 -> 2.6.2
Date: Fri, 14 Feb 2025 19:47:36 +0000
Message-ID: <377415.c2660139660@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415#issuecomment-2660139660
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > this breaks `nixosTests.gitlab`
> > > > something like this will do #356159
> > > 
> > > 
> > > blocking updates is IMHO not the way to go, you should resolve the root cause in gitlab code: [#353632 (comment)](https://github.com/NixOS/nixpkgs/issues/353632#issuecomment-2478696831)
> > 
> > 
> > it is preferred to fix the root cause, but unti that is done, breaking changes will block updates, otherwise they get reverted again
> > > The recent bundler update (#342863) broke the GitLab NixOS test, resulting in a blocked nixos-unstable channel.
> > > The channel had been unblocked by reverting that update again.
> > 
> > 
> > we can/should add `nixosTest.gitlab` to `bundler.passthru.tests` that way we can at least catch this during review
> 
> @kirillrdy I dont really understand why it is so hard to find the root cause? It happened 2 times within the last 4 months. The 4? maintainer of gitlab should act or set their meta.broken=true or similiar??

the root cause is known, bundler writes it's version into Gemfile.lock, and if version mismatches it refuses to proceed

there is no easy solution here, since that check in bundler exists for a good reason.

updating them in tandem is not hard, or we can make gitlab bundle own version of bundler.

marking gitlab as broken is also not an option.

maybe @yayayayaka can suggest something
