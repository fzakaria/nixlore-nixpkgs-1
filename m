From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: update and fix lscpu warning
Date: Wed, 17 Jul 2024 00:48:19 +0000
Message-ID: <322374.c2232080903@nixpkgs.nixlore.dev>
In-Reply-To: <322374@nixpkgs.nixlore.dev>
References: <322374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322374#issuecomment-2232080903
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about that, if `LOKY_MAX_CPU_COUNT` is set, then joblib ignores physical core check altogether, even if it is requested. So `LOKY_MAX_CPU_COUNT` can be set to `NIX_BUILD_CORES` in build environments. The problem comes to propagating that to packages that depend on it, because normally it's some test dependencies that depend on that package, meaning it's run inside sandbox sometime. I know there are hooks, and other things, I will do some research in regard to how they propagate.

The only thing, that if this package is run outside sandbox, but still in build stage, should it use physical cores information then or always use `NIX_BUILD_CORES`.
