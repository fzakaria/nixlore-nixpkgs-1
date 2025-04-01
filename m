From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 01 Apr 2025 17:28:24 +0000
Message-ID: <395160.rc2023365416@nixpkgs.nixlore.dev>
In-Reply-To: <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2023365416
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1208,6 +1208,102 @@ rec {
> [...]
> +    Like `mapAttrsToListRecursive`, but it takes an additional predicate to
> +    decide whether to recurse into an attribute set. If the predicate returns
> +    false, `mapAttrsToListRecursiveCond` does not recurse, but instead applies
> +    the mapping function. If the predicate returns true, it does recurse
> +    without applying the mapping function.
> +
> +    The first argument to the predicate is a list of the attribute names
> +    that form the path to the leaf attribute. The second argument is the

Leaf attribute has not been defined. It seems like a very useful concept, and I've also used it in my comments and suggestions, but the reader is unaware.

I think you could clarify the documentation a lot by making a high level description like:
Determine the nodes of a tree built out of attribute sets, by applying `pred`, then apply a function to the leaves, and return the results of `f` into a list, ordered lexicographically by their attribute path.
