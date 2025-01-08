From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Wed, 08 Jan 2025 17:08:48 +0000
Message-ID: <364620.rc1907522446@nixpkgs.nixlore.dev>
In-Reply-To: <364620.rc1907117799@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev> <364620.rc1907117799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#discussion_r1907522446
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

How about a set `{ error = "..."; }` representing the empty type? Since a "type" is also an attribute set internally this means it is somewhat homomorphic. You can check for the success by checking `result ? error `.

We could extend that set in the future to contain more error related information
