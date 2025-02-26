From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: jemalloc
Date: Wed, 26 Feb 2025 11:57:01 +0000
Message-ID: <380852.c2684752225@nixpkgs.nixlore.dev>
In-Reply-To: <380852@nixpkgs.nixlore.dev>
References: <380852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380852#issuecomment-2684752225
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree we should decide case-by-case whether 'just turning off parallelism' is the right solution, though. I think it should be possible for packages to be reproducible even with parallel building turned on. In this case, since it's a reasonably small package, and not actively maintained, disabling parallel building seemed like a fine (if a bit crude) solution to me.

I believe most packages are reproducible with parallel builds just fine, `cmake` and `meson` even enable parallel builds by default in their setup hooks. As long as it is just a small set of packages that has trouble with parallel builds it should be fine to disable it.

I think in these cases we should always consider the tradeoffs that each option brings. If the non-reproducibility is caused by `enableParallelBuilds` turning it off is very viable. The alternative is to raise the issue upstream and convince the maintainer(s) that this is worth fixing. In my experience this is a very time consuming process, so unless the package is actually important to me I'm not going to bother.
