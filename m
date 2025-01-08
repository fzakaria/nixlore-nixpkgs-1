From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Wed, 08 Jan 2025 12:35:08 +0000
Message-ID: <364620.rc1907117799@nixpkgs.nixlore.dev>
In-Reply-To: <364620.patch.3c911b2aca05@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev> <364620.patch.3c911b2aca05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#discussion_r1907117799
X-GitHub-Login: infinisil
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

I'm a bit worried that this API isn't very future proof, because `null` doesn't allow for better error messages. How about we change it to return a string instead, for now just always "Cannot merge types"
