From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 20:17:06 +0000
Message-ID: <376988.c2637936400@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637936400
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy

> > My conclusion regarding composability of package sets: I won't pursue this again for now, because the base on the NixOS side is just not there, yet. We can't do it.
>
> I hope you don’t get discouraged from working to make fundamental improvements. Not hesitating to roll back changes that cause problems shouldn’t lead us into stagnation and conservatism, because it means we have a good backup plan if something goes wrong. In general I think we should be more proactive to revert and reassess when changes cause problems, because otherwise we hold back evolution until we’re overly confident, precisely because we think we won’t quickly revert if it goes wrong. (Though I realize that in this case we’d already been through a cycle of that before it hit the channels and broke things on a wider scale, and that can be demoralizing.)

I am still motivated to fix the package sets, I just didn't see a way to fix the NixOS side to make this work...

... but that might change with my idea based on what @MattSturgeon proposed here:

> Additionally, if we need access to the un-elaborated input platform args, then these should be exposed as attrs on the nixpkgs instance

I'm currently thinking about whether we could add those input platform args **to the elaborated system itself**. This would kind of turn everything we discussed in this PR upside down. If I was able to reconstruct the input args from the elaborated system itself... would all other pieces fall magically into place?

Everything I dealt with for package set composability and everything we discussed here for nixpkgs arguments... was all under the premise that this is about "input to nixpkgs". What if we treat this as "input to elaborate" instead?

Assume:
- `elaborate` stores the input arguments in an extra attr, let's call this `input`.
- Everyone can freely use `pkgs.stdenv.hostPlatform.input` to get back whatever was used to elaborate this system.
- We can even build a `lib.systems.extend` function or so, which takes an elaborated system and an additional attrset, merges the original inputs and the attrset and returns a newly elaborated system.
- Edit: `lib.systems.equals` would need to **ignore** `input` for comparison.

The status-quo is, that pkgs/top-level doesn't really want to be passed elaborated systems, but the nixos/nixpkgs module did so anyway. I was dead set on adjusting nixos/nixpkgs to stop doing that. But could the above allow the opposite i.e. make pkgs/top-level work with elaborated input, because the "original input" is preserved *inside of that*?

Only an idea, so far, but with the test-suite I added for package set composition, this should be easy to verify for correctness, once implemented.

---

Edit2: One thing that would need to be changed first... all of `stdenv.hostPlatform == stdenv.buildPlatform` wouldn't work anymore. Those would need to be compared with `lib.systems.equals`.
