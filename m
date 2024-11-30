From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.tensorflow: use tensorflow-bin by default
Date: Sat, 30 Nov 2024 22:38:43 +0000
Message-ID: <345658.c2509424583@nixpkgs.nixlore.dev>
In-Reply-To: <345658@nixpkgs.nixlore.dev>
References: <345658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345658#issuecomment-2509424583
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After discussion on Matrix, I think we should move forward with this for now. I hope @zeuner’s work bears fruit and we can have an up‐to‐date TensorFlow source build for 25.05, but as it stands, the outdated TensorFlow source build is keeping alive an [end‐of-life](https://endoflife.date/bazel) Bazel, a CUDA that was scheduled for removal in #342112, and an LLVM version that would otherwise likely be fairly easy to drop. I’m watching #272838 with interest, but the version it would update to would still reference compilers that are causing fuss now.
> 
> I would prefer to merge this and mark the source build as broken so that we can drop the old CUDAs and compilers early in the cycle and benefit from the resulting clean‐up, with the hopes of restoring and switching back to the source build on an up‐to‐date version during the 25.05 cycle, rather than leaving the situation unresolved until we potentially have to rush that before release, having spent effort on keeping the old compilers going before then.
> 
> That said, of course, I’d appreciate @zeuner’s input since they’re the one doing the vital work here :)

To me, `nixpkgs` is an enabler for having the possibility to use and customize even complex pieces of software using their source, even in cases where "classic" distro packagers have given up. So, frankly speaking, if `nixpkgs` would evolve into database of recipes for pulling together binary packages from various sources, it would probably become obsolete for me.

That being said, I'm not too familiar with the necessities the 24.11 release comes with. So, since I'm limited in resources and thus cannot provide a sufficiently tested and polished (up to 2.17 are in the queue) source build of a newer release this month, there might be no better option at this point as to stick with a binary download without control over instruction sets etc.

Just hoping this won't lead to dependencies important to the subsequent TF source builds being removed from `nixpkgs`, making it even harder to proceed with the source build PRs. I'm currently happy to be able to build different versions in the 2.13-2.17 range, which helps fixing remaining bugs as it's possible to bisect on the `tensorflow` commit history and check against `nixpkgs` if necessary.
