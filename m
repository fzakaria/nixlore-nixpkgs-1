From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Wed, 08 Jan 2025 16:00:59 +0000
Message-ID: <364620.rc1907423218@nixpkgs.nixlore.dev>
In-Reply-To: <364620.rc1907113688@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev> <364620.rc1907113688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#discussion_r1907423218
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1107,6 +1107,48 @@ rec {
> [...]
>  
>    };
> +
> +  /**
> +    Merges two option types together.
> +
> +    :::{.note}
> +    Uses the merge function of the first type, to merge it with the second type.

```suggestion
    Uses the type merge function of the first type, to merge it with the second type.
```

This is relevant for solving the "expression problem". Interactions between extensions don't have a natural home. This says that interactions are the responsibility of the first type. Concretely: if the types can be merged, you can only fix it if you control the first.
If you have to deal with a partially applied `mergeTypes`, you are subject to the provided type's merging support, with no way to extend its merging behavior.
If you control the first argument, you can add as much merge support as you like.
