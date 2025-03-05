From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/path: allow CA paths in hasStorePathPrefix
Date: Wed, 05 Mar 2025 09:23:55 +0000
Message-ID: <386774.rc1981012438@nixpkgs.nixlore.dev>
In-Reply-To: <386774.patch.6e2e984af0a2@nixpkgs.nixlore.dev>
References: <386774@nixpkgs.nixlore.dev> <386774.patch.6e2e984af0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386774#discussion_r1981012438
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -159,7 +159,10 @@ let
>      # but this is not fully specified, so let's tie this too much to the currently implemented concept of store paths.
>      # Similar reasoning applies to the validity of the name part.
>      # We care more about discerning store path-ness on realistic values. Making it airtight would be fragile and slow.
> -    && match ".{32}-.+" (elemAt components storeDirLength) != null;
> +    && match ".{32}-.+" (elemAt components storeDirLength) != null
> +    # alternatively match content‐addressed derivations, which do not have a
> +    # store directory prefix.

```suggestion
    # store directory prefix currently.
    # This is a workaround for https://github.com/NixOS/nix/issues/12361
    # which was added during the experimental phase of ca-derivations.
    # Remove this workaround when the issue is fixed.
```
