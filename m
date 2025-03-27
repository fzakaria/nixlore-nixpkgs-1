From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 00:43:03 +0000
Message-ID: <393448.rc2015184413@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015184413
X-GitHub-Login: GaetanLepage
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

> But, you won't get served the original revision if you don't have the default substituter configured. You'll get a hash mismatch because of the impurity of tag-referenced source code. It's state, effectively.

Yes, this can happen indeed. In this case, you know that something is wrong and should open a PR/issue in `nixpkgs`.
Force-pushing tags is a very bad practice and it is not supposed to happen. The current behavior is the best tradeoff we can make. Again, pinning commit hashes manually would not let us benefit from the tooling we have.



> "need to package a specific version" could apply anywhere

What I meant by that is that in some cases, we want to fetch something else than a stable release.
For instance, the last release can be broken and we can decide to fetch an un-released state of the repo. Such packages have their version attributes set to `x.y.z-unstable-2025-01-31`.



> I think that's up to the maintainer. And, yeah, pinning by tag may be how the majority have decided to reference source code - that's unfortunate IMO.

Again, think about the scale of `nixpkgs`. It is ~100,000 packages, ~4m LoC and hundreds of recurring contributors.
There are a lot of tradeoffs between what contributors would individually prefer and the code's global consistency/homogeneity/simplicity. Naturally, we tend to pick simplicity where possible.

> Why?

The best tradeoff to reference the source revision "automatically". This helps ryantm's bot update packages automatically.

> Or, maybe we can start to change the paradigm/default, here.

This would be a major, enormous shift that is probably not even desirable. Again, as far as I understand, the current solution is better than copy-pasting commit hashes by hand.




> Then let's merge it in 😆!

Sure haha! Thanks for this civil and respectful discussion though! Don't hesitate to visit the matrix channel to discuss more freely about how nixpkgs work and why things are the way they are.
Of course, many things can be improved and there are plenty of innovative ideas to be had!
