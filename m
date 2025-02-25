From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 22:34:52 +0000
Message-ID: <384099.c2683447183@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2683447183
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- 

> but it requires that we actually have code review standards to ensure that people don't incorrectly force the nix implementation to one implementation or another when they think "i want a nix"

Yes, but I think that is just life. It's not good to kick Nix off the "Nix" name because we lack static analysis tools.

> and making that also happen for external projects is a tall order.

Again, that's just life I think. If we need better opt-in diagnostic tools around changing best practices regarding metapackages, that is also a general issue worth solving, not something to be solved with a one-off policy exception.

> Regardless of whether we have this as an "allow-list" or a "deny-list" implementation in the end, we need to have the packages that *cannot be expected to build with nix `master`* distinguished from any others, so that nix master can be tested by replacing pkgs.nix.

I don't think this problem has anything to do with Lix vs Nix substitutability. Any such package should depend on `nix_x_y`. This is, again, standard practice for packages whose reverse dependencies require explicit versions.

(The long term solution is either getting these packages off the C++ ABI, or getting Nix developers working on them too, like me on Hydra. Same thing goes for the versions of `nix-eval-jobs` and maybe `hydra` in the Lix monorepo, of course; neither of us claim to have a stable C++ API.)

> this PR is a first step in that future by fixing the problem that you cannot test nix master on client systems that install a pile of tools even if those tools want nixos/nix specifically as pkgs.nix.

I don't think so. I think the first step is pinning Nix versions in projects that require them, per the above.

------

@RaitoBezarius 

> We want to get the ball moving, so we are proposing to start by the complementary of the disallow-list.

My understanding of standard Nixpkgs practices this is a very peculiar way to start the ball rolling. Standard Nixpkgs practices are:

 - Pin specific versions
 - Introduce new names for intensionally-defined meta packages

for getting the ball rolling

In fact, It is perfectly fine if the intensional definition is WIP while it is seen empirically what parts of the interface things are using, in fact. The provisional WIP nature just needs to be the documented, with the idea that as the whitelist grows, the intensional definition is clarified.
