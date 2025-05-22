From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cc-wrapper: add support for `strictflexarrays1` & `strictflexarrays3` hardening flags
Date: Thu, 22 May 2025 19:08:51 +0000
Message-ID: <400408.rc2103234567@nixpkgs.nixlore.dev>
In-Reply-To: <400408.patch.3f1a00c79d0d@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev> <400408.patch.3f1a00c79d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408#discussion_r2103234567
X-GitHub-Login: philiptaron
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

`unique` is sometimes costly since it's `O(n^2)` with the length of the list as I understand it -- could we solve the multiple entries in bash? Do we already do that?
