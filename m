From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Thu, 23 May 2024 19:37:03 +0000
Message-ID: <314058.rc1612214303@nixpkgs.nixlore.dev>
In-Reply-To: <314058.patch.d376fb3c70f4@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev> <314058.patch.d376fb3c70f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#discussion_r1612214303
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1036,6 +1036,17 @@ let
>    defaultOrderPriority = 1000;
>    mkAfter = mkOrder 1500;
>  
> +  /*
> +    For use with options of type `attrsOf *`, `lazyAttrsOf *`, or `listOf *`.
> +    Accepts a value that is merged with every element defined elsewhere. May
> +    also accept a function that takes the attribute name or index (1-based),

This thread preallocated for bikeshedding the choice of 1-based indexing.

I made an arbitrary choice here but AFAIK (not far) Nixpkgs is somewhat incoherent in which of these it uses by default. `imap` defaults to 1-indexed (but has explicit `imap0` and `imap1` options), `elemAt` defaults to 0-indexed (and has no `elemAt1` alternative). Values displayed to users seem to be 1-indexed.
