From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Wed, 03 Apr 2024 10:14:05 +0000
Message-ID: <299589.c2034156933@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2034156933
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `lib/libdevice_operations.a`
> 
> Do we even need the static library? Is it stripped?

Yes, we need it. It is a fat binary file with a a lot of of GPU-specific code for each target GPU, which is used by other parts of ROCm.

I checked the log and yes, it is stripped:
```
stripping (with command strip and flags -S -p) in  /nix/store/sfybgqj64vhgp386fd3xw0fkjx0wvzwf-composable_kernel-6.0.2/lib
```
I would prefer if we first found an acceptable solution to get caching to work for users of ROCm, because especially `composable_kernel` is a real pain to build in terms of hardware requirements and how long the build takes. We could then always switch to a better solution when we find one that we can implement with a reasonable amount of effort.

Another alternative to this PR would probably be setting a long enough `meta.timeout` for the few consumers of `composable_kernel` (`migraphx` and `miopen`) so it can be rebuilt on the fly while building those.
Though I barely know anything about Hydra, so I don't know if it would behave how I would imagine.

In case the bandwidth and storage costs are actually proportional to compressed size I think it would make sense to tie Hydra's output size limit to compressed size to avoid these kinds of workarounds as much as possible.
