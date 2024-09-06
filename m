From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: mark as broken on x86_64-darwin
Date: Fri, 06 Sep 2024 14:38:00 +0000
Message-ID: <340088.c2334208530@nixpkgs.nixlore.dev>
In-Reply-To: <340088@nixpkgs.nixlore.dev>
References: <340088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340088#issuecomment-2334208530
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a package this critical is broken, we can’t just mark it broken and move on. We _have_ to fix it or else drop support for the platform entirely. If `stdenv` breaks on one of the big platforms, the answer isn’t “mark it broken”, it’s “hey we need to drop everything and fix this right now”. Reverse dependencies of Nix aren’t _quite_ that level of critical, but they’re still vital to basic platform support.
> 
> So, in other words, this PR basically equates to “casually drop `x86_64-darwin` support”, hence the pushback :) I don’t think you did anything wrong here but it’s not a viable path forward unless we truly exhaust every other option.
> 
> (I guess merging this package wouldn’t strictly make anything worse. The channel won’t progress if Nix won’t build, anyway. But we’d need to fix it and revert it ASAP.)

Thank you for the detailed clarification.

- For this package: I didn't know at first that it was somehow linked to `nix` itself. As it only appeared to fail when `nixpkgs-review`-ing some PRs but not others, I thought that it was not as critical. I now perfectly understand that fixing it should be a priority.
- My question was more general and I was thinking of non-critical packages. Basically, from my understanding, "failing but not marked as broken" is an _undesired_/_temporary_ state. A package that does not build should "quickly" either be fixed or marked as broken (along with the relevant `Build failure` issue). There is no advantage in keeping failing packages around, wasting CPU time at trying to build them.
  Is this analysis correct or should failing non-critical packages be left as is in some specific situations ?
