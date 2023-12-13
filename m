From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.hasStorePathPrefix`: init
Date: Wed, 13 Dec 2023 13:08:40 +0000
Message-ID: <273883.rc1425332048@nixpkgs.nixlore.dev>
In-Reply-To: <273883.patch.d4b7b1540726@nixpkgs.nixlore.dev>
References: <273883@nixpkgs.nixlore.dev> <273883.patch.d4b7b1540726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273883#discussion_r1425332048
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -321,6 +344,62 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    Instead this function only handles path values themselves,
> +    which occur when Nix files in the store use relative path expressions.
> +    :::
> +
> +    Type:
> +      hasStorePathPrefix :: Path -> Bool
> +
> +    Example:

Reorder these to convey the most important information fastest.

1. `/nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo/bar/baz`
2. `/nix/store`
3. `/nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo`
4. the other things that aren't store paths.
5. the derivation (I think virtually everyone would guess that one right)
