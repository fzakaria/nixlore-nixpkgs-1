From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cc-wrapper: add support for `strictflexarrays1` & `strictflexarrays3` hardening flags
Date: Fri, 23 May 2025 18:06:04 +0000
Message-ID: <400408.rc2105188632@nixpkgs.nixlore.dev>
In-Reply-To: <400408.rc2103234567@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev> <400408.rc2103234567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408#discussion_r2105188632
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -356,14 +359,16 @@ let
> [...]
>        dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || !stdenv.hasCC;
>  
> -      hardeningDisable' =
> -        if
> -          any (x: x == "fortify") hardeningDisable
> +      concretizeFlagImplications =
> +        flag: impliesFlags: list:
> +        if any (x: x == flag) list then unique (list ++ impliesFlags) else list;

I've been hoping for the sort-based `uniq` from #119286 to be included for a while now for exactly this reason, but it feels like I'm the only one interested in it.

It's done in nix instead of bash in attempt to avoid rebuilds for equivalent flag-sets (though it doesn't yet do this fully - if I had the above, faster `uniq` implementation, I would add more calls to it to make it watertight).

You do raise a point though - I could reduce these all to a single `unique` call (which we already do for `fortify`/`fortify3`).
