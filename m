From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.tensorflow: use tensorflow-bin by default
Date: Mon, 18 Nov 2024 13:21:38 +0000
Message-ID: <345658.c2483029804@nixpkgs.nixlore.dev>
In-Reply-To: <345658@nixpkgs.nixlore.dev>
References: <345658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345658#issuecomment-2483029804
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussion on Matrix, I think we should move forward with this for now. I hope @zeuner’s work bears fruit and we can have an up‐to‐date TensorFlow source build for 25.05, but as it stands, the outdated TensorFlow source build is keeping alive an [end‐of-life](https://endoflife.date/bazel) Bazel, a CUDA that was scheduled for removal in https://github.com/NixOS/nixpkgs/pull/342112, and an LLVM version that would otherwise likely be fairly easy to drop. I’m watching https://github.com/NixOS/nixpkgs/pull/272838 with interest, but the version it would update to would still reference compilers that are causing fuss now.

I would prefer to merge this and mark the source build as broken so that we can drop the old CUDAs and compilers early in the cycle and benefit from the resulting clean‐up, with the hopes of restoring and switching back to the source build on an up‐to‐date version during the 25.05 cycle, rather than leaving the situation unresolved until we potentially have to rush that before release, having spent effort on keeping the old compilers going before then.

That said, of course, I’d appreciate @zeuner’s input since they’re the one doing the vital work here :)
