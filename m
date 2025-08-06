From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Wed, 06 Aug 2025 15:09:16 +0000
Message-ID: <405317.rc2257511611@nixpkgs.nixlore.dev>
In-Reply-To: <405317.rc2247659463@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.rc2247659463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2257511611
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +  /**
> +    A function which transfers all definitions from one option to another.
> +    This is useful for renaming options, and also for including properties from
> +    another module system, including sub-modules.
> +
> +    Naturally, definitions are only transferred if the option is defined.
> +    Supplying a non-option value is also silently ignored, which is useful for
> +    referencing options which may not exist.

This relates to https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247694843

I.e. the function accepts `(options.foo.bar or {})` as an option value, silently ignoring if `{}` is passed because `.foo.bar` isn't present in `options`.

> What is a non-option value here?

Anything that doesn't satisfy `lib.isOption`.

> Who/what is doing the referencing?

The caller. "Referencing" maybe isn't the best terminology.

The sentence is trying to convey that the reason the function ignores non-options is to allow the calling code to do `or {}` or `or null` or similar when attempting to access an option that may or may not be present.
