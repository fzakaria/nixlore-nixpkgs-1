From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_10
Date: Tue, 06 May 2025 17:10:29 +0000
Message-ID: <403985.c2855333435@nixpkgs.nixlore.dev>
In-Reply-To: <403985@nixpkgs.nixlore.dev>
References: <403985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403985#issuecomment-2855333435
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more research:

Since NixOS 24.11 [seems unaffected](https://hydra.nixos.org/build/296107018), I bisected through the past 5 months of NixOS unstable and rebuild linux v5.10.236 with each commit (I simply adapted `kernels-org.json` in each checkout before building `linuxKernel.kernels.linux_5_10`).  That uncovered https://github.com/NixOS/nixpkgs/commit/a187f23b4fd57f49b97827b2a3ed7eb751c2c960 as the offending commit.  And indeed, when I remove `OF_OVERLAY` from `common-config.nix`, the kernel builds fine.  However, that commit already [got backported](https://github.com/NixOS/nixpkgs/commit/f3284cf74ebc9eb7dc2bd72931c3acb21eeb562b) to NixOS 24.11 [some time ago](https://github.com/NixOS/nixpkgs/pull/392755), apparently without doing any harm to the kernel build.  This suggests that `OF_OVERLAY` somehow touches the cause of the build failure, but is not the sole contributor.

So I bisected again through the past 5 months of NixOS unstable and rebuild linux v5.10.236 with each commit: This time I not only adapted `kernels-org.json` to force the kernel version to v5.10.236, but also added `OF=option yes; OF_OVERLAY=option yes;` to `common-config.nix` before building the kernel.  After a painful bisection through a staging cycle, that uncovered https://github.com/NixOS/nixpkgs/commit/78a09ac680cb37ef934165195d6fbefd23adcaef as the offending commit, that is, [the most recent update of `pahole` from v1.27 to v1.29](https://github.com/NixOS/nixpkgs/pull/374731).  Unfortunatelly, the [pending update to `pahole` v1.30](https://github.com/NixOS/nixpkgs/pull/400844) does not fix the issue.

So I checkout out [a recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/7a2622e2c0dbad5c4493cb268aba12896e28b008) and bisected through https://git.kernel.org/pub/scm/devel/pahole/pahole.git .  That uncovered https://git.kernel.org/pub/scm/devel/pahole/pahole.git/commit/?id=184dcaa47cd40444eddebc97530492fb10415d0b as the offending commit.

*sigh* .. I have no idea what's happening here, nor if those observations might help in any way.  It seems that `OF_OVERLAY` is enabling some code in the kernel -- code that might be affected by the kernel commits I documented in the issue text -- that the new `pahole` then somehow trips over.

Notifying `pahole` maintainers: @bosu @martinetd , maybe you have an idea what is happening here.

If there is no fix in sight, I suggest to disable `OF_OVERLAY` at least for the `5.10` kernel series.  I don't know what `OF_OVERLAY` does, but I guess a kernel without `OF_OVERLAY` is still better than a kernel that won't build.  I can prepare a pull request.  Any thoughts?
