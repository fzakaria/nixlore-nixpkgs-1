From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 23:50:37 +0000
Message-ID: <384099.c2683546503@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2683546503
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Plugins should be solved with nix.withPlugins or similar. A nixForLinking is not good enough because if anyone changes their Nix to be something else (for sake of argument, imagine NixOS setting), chaos will still reign. The choice of the libraries that the executable and plugins share must be as "bound as late" as possible.

I agree, we should remove `plugin-files` from nix.conf and probably replace it with a wrapper. This is unrelated to this PR.

I consider it counter to making any progress to require that we solve all the problems when this PR makes it possible to QA `nixos/nix` master on real systems today, which was not possible in the past. Lix has had this capability for a year via the Lix overlay and we are prepared to maintain it into the future if this PR gets blocked on fixing everything.

Lix doesn't really consider plugins to be a reasonable use case and does not care about making using them easier, because there effectively are not any. The way that stuff that links to Lix works is that it is maintained on HEAD in lockstep with Lix itself, and releases are cut for each Lix release. This isn't how third party things that link to nix work; they are maintained in a more reactive manner today, and it works.

The way that I see the third party stuff working in the future is:
- nix-eval-jobs for lix is shipped as lix.nix-eval-jobs, which uses `finalAttrs.finalPackage` to get the correct lix.
  - maybe there is an alias for it as `lix-eval-jobs` or something in pkgs, idk
- plugins are shipped similarly as attributes below the nix implementation, *not* as top-level packages.
- things like nix-du that do not necessarily need to link to the *chosen* nix version but are still useful are still maintained in lockstep with nixVersions.stable upgrades, since they provide useful QA and it is not a high cost to keep doing.

  The difference between nix-du and nix-eval-jobs is that if you are using nix-eval-jobs in a corporate environment with a deliberately pinned `nix` you probably know exactly which `nix` is supposed to be evaluating your code and would like to have one appropriate to that `nix` version. That is, `nix-eval-jobs` is very version sensitive *for users* due to the evaluator/etc in large-scale use cases.

We are posting this PR because:
1. It makes an incremental improvement in the status quo, which primarily benefits Nix.
2. It encodes a social relation of how the people who link to nix work, supported by several years of experience by Raito and I either maintaining pkgs.nix or being very close to it. That is, it ensures that the social relation with respect to `pkgs.nix` upgrades remains as it has for years. This social relation minimizes closure size and also gets earlier downstream testing of `pkgs.nix` upgrades with other software's test suites; it decreases regressions and improves QA.
3. It can easily be replaced in the future when someone invents something better. It's not big. It is not complicated. It can be removed with a sed -i for whatever the replacement is.

> However, when linking is not involved, version synchronicity is not necessary. If there are daemon protocol breakages, this is the fault of the Nix developers, not the fault of Nix users for trying out what is supposed to be a supported combination.

(I agree that the protocol is supposed to be compatible, if https://github.com/NixOS/nix/issues/9961 is fixed)

I agree. This is why replacing `pkgs.nix` with a compatible CLI and incompatible C++ API/ABI needs to not break things, so that things that don't link to nix can be QA'd against newer versions before release. This PR achieves that incrementally in a way that doesn't require rewriting things or changing the social relations involved in downstream maintenance.

It sounds like we should just merge this as-is, since it benefits you and is very easy to replace later. Do you have any better suggestions for the name?
