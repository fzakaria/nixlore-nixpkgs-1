From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: enable cross-compilation
Date: Thu, 21 Dec 2023 15:00:45 +0000
Message-ID: <275560.c1866431713@nixpkgs.nixlore.dev>
In-Reply-To: <275560@nixpkgs.nixlore.dev>
References: <275560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275560#issuecomment-1866431713
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's only possible now because cuda-packages.nix generates all of the different versions of the package set. Without those changes, we'd still be using callPackage to create each version of the CUDA package set, which would mean evaluating the modules once for each version we create.

I probably like your solution better, but I thought (now I'm unsure) Nix would just cache the `evalModules` and reuse it between different `cudaPackage`s as long as it was invoked with the exact same static arguments? E.g.

```
# cuda-packages.nix:
# ...
  final: {
    extraModules = [];
    # all-modules.nix doesn't depend on final or on cudaVersion,
    # although we do create a thunk until we've computed final.extraModules
    metadata = (evalModules { modules = [ ../pkgs/cuda-modules/all-modules.nix ] ++ final.extraModules; }).config
    # ...
  }
# all-packages.nix:
  # now cudaPacckages_11_8.metadata contains information about all of the known cuda releases, not just 11.8;
  # that's probably weird, but does this affect performance?
  cudaPackages_11_8 = callPackage ...;
```

Introducing top-level `cudaVersions` would also be consistent with like `boostVersions` and what else we've got.

> I moved them because I felt it made more sense for them to be in the same directory as the thing which is reading and processing them (same reason why gpus.nix and nvcc-compatibilities.nix were moved)

That's probably OK to do (I haven't looked in detail), and even to do it now, but I'd ask you to submit it in a separate PR as soon as you think that particular change is ready. It's a refactoring which we here risk conflating with other potentially breaking changes?

A bit of reflection on the previous big change follows. Looking at the title, I expect this PR (in its final state) to be about enabling splicing. That sounds relatively contained, and probably shouldn't affect the native builds at all. The current diff clearly contains more. I'd guess this to mean that enabling splicing actually depends on other tasks which involve moving things around and regenerating the manifests. And it's only natural to start by solving all of these tasks in the same branch, because you can't look into the future and see if you're going to encounter more obstacles that'd make you change your mind about the previous decisions. However, as we get closer to merging, we should assign more value to disentangling the individual changes, and the earlier the better. Solving multiple tasks at once, this patch now potentially affects everything. Just like we had to assume for the multiplatform PR (we expected it'd break something, we couldn't predict what). If those tasks and refactors went in separate PRs, there'd be a chance that each individual one would end up "small enough" (the new manifests affect every package, but in a homogeneous way because it's  a change of the same "type" everywhere). We also could merge those dependencies earlier, which means that we could "test" them in the unstable channels before you have finished working on the actual cross-compilation feature. To conclude, I'd absolutely hate to block you or interrupt your flow, but I think there are benefits to having split things up by the time of merging, and to reviewing and merging dependencies earlier
