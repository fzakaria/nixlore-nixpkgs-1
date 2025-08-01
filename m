From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 10:46:37 +0000
Message-ID: <405317.rc2247659463@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247659463
X-GitHub-Login: roberth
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

What is a non-option value here? Who/what is doing the referencing?
