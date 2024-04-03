From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Wed, 03 Apr 2024 14:04:36 +0000
Message-ID: <299589.c2034714478@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2034714478
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another alternative to this PR would probably be setting a long enough `meta.timeout` for the few consumers of `composable_kernel` (`migraphx` and `miopen`) so it can be rebuilt on the fly while building those.
> Though I barely know anything about Hydra, so I don't know if it would behave how I would imagine.

Turns out this would not even work because `miopen` is practically the same size as `composable_kernel` so it will not get cached either. In practice this PR still reduces the problem by orders of magnitude, since building `miopen` will only take ROCm users about 10 minutes. Packages further downstream like `torchWithRocm` should be cached, since they are a lot smaller.
