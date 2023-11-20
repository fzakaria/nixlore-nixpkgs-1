From: "narang99" <narang99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remove cov-core, nose-cov and fix their dependencies
Date: Mon, 20 Nov 2023 19:53:40 +0000
Message-ID: <267495.c1819703436@nixpkgs.nixlore.dev>
In-Reply-To: <267495@nixpkgs.nixlore.dev>
References: <267495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267495#issuecomment-1819703436
X-GitHub-Login: narang99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the usages of cov-core to remove it and the following packages use it:
- pylti (commit is old, but it doesn't look like we'll take this out). Last commit: 2020
- nose-cov (the last commit's 2012, accessing its source page on PyPI shows 404, definitely can remove it)
   - I don't see refs of this package, so should be easy to remove
- dyn (this has a recent last release [2023])

@natsukium 

I can start taking out `nose-cov` and try removing `cov-core` refs in the other two, but can you help me understand how I can locally test it out? Just wanna know what unit tests I should run, don't wanna run the whole suite as it looks big
