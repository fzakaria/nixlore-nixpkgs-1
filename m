From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cuda-modules: rewrite setup hooks
Date: Wed, 10 Apr 2024 00:26:45 +0000
Message-ID: <302694.c2046242311@nixpkgs.nixlore.dev>
In-Reply-To: <302694@nixpkgs.nixlore.dev>
References: <302694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302694#issuecomment-2046242311
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge of some interest -- we're not in the global scope in the body of these setup hooks, I believe. I was running into errors when trying to use the associative arrays `cudaHostPathsSeen` and `cudaOutputToPath` in `extendcudaHostPathsSeen` inside `setup-coda.sh`. I've kept the `-g` flag; in the case you're in the global scope, it *is* a no-op so at the worst it doesn't hurt anything.
