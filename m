From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Thu, 09 Jan 2025 09:53:48 +0000
Message-ID: <364620.rc1908464326@nixpkgs.nixlore.dev>
In-Reply-To: <364620.rc1907117799@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev> <364620.rc1907117799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#discussion_r1908464326
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1107,6 +1107,48 @@ rec {
> [...]
> +
> +    : `a` (option type): The first option type.
> +    : `b` (option type): The second option type.
> +
> +    # Returns
> +
> +    - The merged option type.
> +    - `null` if the types can't be merged.

I made this an attribute set `{ error = ... ; }` for now.
I think this is the best compromise that is extensible in the future.

Error case alternatives:

- string: `Some Error`: Not extensible in the future. (Cannot hold other attributes)
- null: `null`: Leaks an implementation detail. Cannot hold any helpful information about the actual problem.
- `Throw "error"`: Downstream projects cannot handle error cases. (downstream wrapping with  `TryEval` not a good idea either, since the error is not made accessible)
