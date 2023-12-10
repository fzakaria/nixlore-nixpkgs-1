From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable debug info
Date: Sun, 10 Dec 2023 14:19:51 +0000
Message-ID: <272009.c1848978624@nixpkgs.nixlore.dev>
In-Reply-To: <272009@nixpkgs.nixlore.dev>
References: <272009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272009#issuecomment-1848978624
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I didn't say we couldn't, but writing that code takes more time, while the revert is quick.
> 
> How long does it take to conservatively write `separateDebugInfo = stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64`? We don't need to be exhaustive at first, but we could stay at near 100% coverage with no more effort than a revert.

I meant to say, I did not have access to a beefy aarch64 builder, so I couldn't say for sure that PR *does not* also regress aarch64-linux. The report was about 32bit only, but maybe aarch64 was broken too, who knows? I figured the revert was easier, unbreaking staging, while this can be refined without too much of a rush.
