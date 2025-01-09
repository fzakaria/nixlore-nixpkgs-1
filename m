From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Thu, 09 Jan 2025 09:39:24 +0000
Message-ID: <364620.rc1908441261@nixpkgs.nixlore.dev>
In-Reply-To: <364620.rc1907113688@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev> <364620.rc1907113688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#discussion_r1908441261
X-GitHub-Login: hsjobeki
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

I had similar thoughts as roberth. If you want to change some of the merge behavior its important to know that merging is not commutative. In most cases it might be, but thats only true when both types are the same anyways.
