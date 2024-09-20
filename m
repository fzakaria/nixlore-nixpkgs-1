From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_{10*,11*}: warn about upcoming removal
Date: Fri, 20 Sep 2024 14:59:07 +0000
Message-ID: <342112.c2363933638@nixpkgs.nixlore.dev>
In-Reply-To: <342112@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112#issuecomment-2363933638
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh actually, isn't it that we have to remove all the in-tree consumers of the aliased packages? I think it's OK to have a package set attributes wrapped in `warnIf`, but it's not OK if any of the `outPath` computations depend on that attribute (I might be making this up)

So the reason for the weird `enableAliases` condition is that AIUI all the Nixpkgs checks that make sure there are no warnings also disable aliases (to check that aliases aren’t being used in‐tree). Basically it’s a gross hack to deliver a warning to the majority of end users without breaking CI. The correct solution would be the [problems infrastructure](https://github.com/NixOS/rfcs/blob/62d1245ec1eae275edb996229585637035c02538/rfcs/0127-issues-warnings.md) (see also https://github.com/NixOS/nixpkgs/pull/338267), but it doesn’t exist yet.

The problem is that apparently the assumption isn’t true, or something else really weird is happening? But it’s going to take some diving to figure out.

The alternative would be to deal with all the reverse dependencies first, but that’s not a great idea since e.g. we still need DCGM to carry the dependencies for the next release cycle to maintain support.

> Please don't burn out

Oh don’t worry you’re stuck with me, and I’ll never stop removing things 😆 Though I’ll probably just look at TensorFlow (and maybe TensorRT since it seems important?) and leave the rest to others once the deadline is set, since I’m really not qualified to poke at this stuff and don’t use it myself.
