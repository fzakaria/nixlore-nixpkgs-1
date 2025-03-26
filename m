From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Wed, 26 Mar 2025 23:14:13 +0000
Message-ID: <393448.rc2015116392@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015116392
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

> I'm not sure what you're talking about, tags can be force pushed, but they usually are not.

Okay, usually things won't break, then. But, I'd rather have stronger guarantees.

> Pinning revs would require a bigger discussion

Well, we can have a bigger discussion, I guess, but you can find many uses of SHA-1 revisions within `nixpkgs`, already. `buildGoModule` supports them and insofar as they're more immutable then I'd like to use them.

>  and in my opinion they don't have a real benefit over tags while requiring more work.

They don't require more work (`git rev-parse HEAD` vs. `git rev-parse $TAG` and then same copy-paste). The benefit is that revisions unambiguously point to a specific change set - tags don't. Also, I'm the proposed maintainer of this package - so, I should be the one worried about extra work, here, and I'm not, really. If someone else takes over maintenance and wants to switch to tag-pinned revisions then :shrug: .

> This is not possible since the code is pinned by a hash, different code would have a different hash.

It is possible and happens all the time (despite different source code producing a different hash). Maybe you've run into this and never knew. https://github.com/NixOS/nixpkgs/issues/170350 and https://github.com/NixOS/nixpkgs/pull/170349 and the like.
