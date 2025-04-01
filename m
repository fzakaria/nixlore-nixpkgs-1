From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 01 Apr 2025 17:17:56 +0000
Message-ID: <395160.rc2023319591@nixpkgs.nixlore.dev>
In-Reply-To: <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2023319591
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1208,6 +1208,102 @@ rec {
> [...]
> +    mapAttrsToListRecursiveCond (path: as: true) f set;
> +
> +  /**
> +    Like `mapAttrsToListRecursive`, but it takes an additional predicate to
> +    decide whether to recurse into an attribute set. If the predicate returns
> +    false, `mapAttrsToListRecursiveCond` does not recurse, but instead applies
> +    the mapping function. If the predicate returns true, it does recurse
> +    without applying the mapping function.

The mapping function _is_ applied recursively though.
