From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.hasStorePathPrefix`: init
Date: Wed, 13 Dec 2023 17:46:42 +0000
Message-ID: <273883.rc1425693031@nixpkgs.nixlore.dev>
In-Reply-To: <273883.rc1425332048@nixpkgs.nixlore.dev>
References: <273883@nixpkgs.nixlore.dev> <273883.rc1425332048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273883#discussion_r1425693031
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

There's `drvPath` on all packages, but the semantics are odd.
- https://github.com/NixOS/nix/issues/7910

There's little reason to reference derivation paths as strings, let alone path values, so this is more than good enough.
