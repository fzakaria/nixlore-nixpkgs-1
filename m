From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Tue, 03 Jun 2025 19:56:11 +0000
Message-ID: <412768.c2936960037@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-2936960037
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron thanks for taking the time to review!

1.  After incorporating the suggested changes I'll need to tweak the docs to remove references to `env.mainProgram`, and make adjustments for `pname`. 
I'll be slightly changing the `hook.sh` to flatten the if statements (3 levels of ifs are too deep for my liking), but otherwise all is good I think.

2. https://github.com/NixOS/nixpkgs/pull/413663 fixes the eval errors stemming from `buildGraalvmNativeImage`; its defaulting of `mainProgram = executable` where `executable ? args.pname` breaks this PR's eval (I wonder if this is in fact an occurrence of https://github.com/NixOS/nixpkgs/issues/277994?) (and if it is, it might just the kind of occurrence that this PR can remedy!) There is also the `glibc` eval error that can be found [here](https://github.com/NixOS/nixpkgs/actions/runs/15368204605/job/43243804338?pr=412768), but your [comment](https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2124717323) would fix this.
We'll also need to rerun @LordGrimmauld's script and see if anything noteworthy breaks, but I am cautiously optimistic.

3. ~~As documented in the PR, `meta.mainProgram` now influences rebuilds. This is a departure from the status quo, where `meta` does not cause an effect on rebuilds. I don't think the ramifications of this are massive (why would one name a `mainProgram` that does not point to a valid program?)~~ `lib.getExe` already influences rebuilds this way.
In fact, `versionCheckHook` considering `meta.mainProgram` provides a better interface than `versionCheckProgram`, as this requires slightly awkward usage of `${placeholder "out"}` to pick the path to the binary. Considering that `meta.mainProgram` already influences `lib.getExe`, I don't think it's an issue for this is happen. I don't think `mainProgram` changes very often anyhow 😄 

4. I'm out of ideas on this one 😄. I'm not aware of any alternate sources of `mainProgram`, and `pname` should not be considered due to the aforementioned issue (and the spirit of this PR!)
