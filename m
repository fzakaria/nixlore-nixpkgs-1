From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 02:26:32 +0000
Message-ID: <393448.rc2015416723@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015416723
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule {
> +  pname = "opkssh";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "openpubkey";
> +    repo = "opkssh";
> +    rev = version;

> > But, you won't get served the original revision if you don't have the default substituter configured. You'll get a hash mismatch because of the impurity of tag-referenced source code. It's state, effectively.
>
> Yes, this can happen indeed. In this case, you know that something is wrong and should open a PR/issue in `nixpkgs`. Force-pushing tags is a very bad practice and it is not supposed to happen. The current behavior is the best trade-off we can make. Again, pinning commit hashes manually would not let us benefit from the tooling we have.

A few things:
1. Pretty normal for some projects to force-push tags (at least, we shouldn't enforce/restrict policy around the hopes/assumptions of how other people act in concert - when possible, we should act on technical restrictions). I'm not sure about very bad practice or not supposed to happen - seems like on the spectrum of horrible human decisions force-pushing a tag doesn't rank very highly and if there's no enforcement to prevent something from happening then it's hard to say it's "not supposed to".
3. \<git revision\>:\<source hash\> is 1:1, \<tag\>:\<source hash\> is 1:m for `m` force-pushes (which are theoretically unbounded). Feels not good if we want a correspondence between source code checkout and its hash.
4. Regarding tooling, I checked out `nix-update`'s documentation (not sure if/how it relates to `ryantm`'s bot) but is there  really no ability to infer tag/version from revision and use that to bump the revision based on a new tag (according to some moment in time)?

> > "need to package a specific version" could apply anywhere
>
> What I meant by that is that in some cases, we want to fetch something else than a stable release. For instance, the last release can be broken and we can decide to fetch an un-released state of the repo. Such packages have their version attributes set to `x.y.z-unstable-2025-01-31`.

Mmmmm, okay. I guess there could be other cases, too :smile:.

>
> > I think that's up to the maintainer. And, yeah, pinning by tag may be how the majority have decided to reference source code - that's unfortunate IMO.
>
> Again, think about the scale of `nixpkgs`. It is ~100,000 packages, ~4m LoC and hundreds of recurring contributors. There are a lot of tradeoffs between what contributors would individually prefer and the code's global consistency/homogeneity/simplicity. Naturally, we tend to pick simplicity where possible.

For sure. But, I think what's "simple", here, can be argued on both sides since there are trade-offs for both approaches (like, one might claim that the \<rev\>:\<hash\> approach is "simpler" since it requires less investigation in order to determine if/how the source code changed apart from the "label").

But, also, I think we need to give maintainers a bit of flexibility to own some of the ad-hoc variations between different package definitions. Or, else, who really owns the maintenance of the package? Happy to put anyone else's name, here. I'd defer to anyone else who'd rather maintain the package for any reason as long as it builds. But, if I'm owning it then I'd prefer a more-correct/more-pure solution to established convention.

>
> > Why?
>
> The best tradeoff to reference the source revision "automatically". This helps ryantm's bot update packages automatically.

Asking for emphasis, here: Does `ryantm`'s bot not have the ability to do something like:
1. Parse `rev = "deadbeef";` to infer tag associated with `"deadbeef"`, if one exists.
2. Assuming a tag like `refs/heads/v1.2.3` is associated with `"deadbeef"` and `refs/heads/v1.2.4` also exists then perform `git rev-parse refs/heads/v1.2.4` and replace `"deadbeef"` with that result.

>
> > Or, maybe we can start to change the paradigm/default, here.
>
> This would be a major, enormous shift that is probably not even desirable. Again, as far as I understand, the current solution is better than copy-pasting commit hashes by hand.

Well, people are copy-pasting tags by hand (or typing it manually but it's really irrelevant, I think).

>
> > Then let's merge it in 😆!
>
> Sure haha! Thanks for this civil and respectful discussion though! Don't hesitate to visit the matrix channel to discuss more freely about how nixpkgs work and why things are the way they are. Of course, many things can be improved and there are plenty of innovative ideas to be had!

Thank you, too! I'm combative only to try to reach a resolution, here. Obviously, I want to try to maintain my position - but if it's clear that packaging it this way is a net disadvantage to everyone in the community because automation can't support bumping the revision and/or because the pattern will be so foreign/unmaintainable that it would confuse any future maintainers then okay (but I don't think there's any way that the latter is true, really)....
