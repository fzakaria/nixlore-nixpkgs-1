From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.hasStorePathPrefix`: init
Date: Wed, 13 Dec 2023 13:00:53 +0000
Message-ID: <273883.rc1425323303@nixpkgs.nixlore.dev>
In-Reply-To: <273883.patch.d4b7b1540726@nixpkgs.nixlore.dev>
References: <273883@nixpkgs.nixlore.dev> <273883.patch.d4b7b1540726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273883#discussion_r1425323303
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -120,6 +123,26 @@ let
> [...]
> +    # path starts with the store directory (typically /nix/store)
> +    listHasPrefix storeDirComponents components
> +    # is not the store directory itself, meaning there's at least one extra component
> +    && storeDirComponents != components
> +    # and the first component after the store directory has the expected format.
> +    # NOTE: We could change the hash regex to be [0-9a-df-np-sv-z],
> +    # because these are the actual ASCII characters used by Nix's base32 implementation,
> +    # but this is not fully specified, so let's not.

```suggestion
    # but this is not fully specified, so let's tie this too much to the currently implemented concept of store paths.
    # Similar reasoning applies to the validity of the name part.
    # We care more about discerning store path-ness on realistic values. Making it airtight would be fragile and slow.
```
