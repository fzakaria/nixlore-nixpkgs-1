From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Sat, 28 Sep 2024 08:43:35 +0000
Message-ID: <344216.rc1779445846@nixpkgs.nixlore.dev>
In-Reply-To: <344216.rc1779443655@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev> <344216.rc1779443655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1779445846
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -427,21 +427,28 @@ rec {
> [...]
>         (showOption ["foo" "<name>" "bar"]) == "foo.<name>.bar"
> +       (showOption ["foo" "<myPlaceholder>" "bar"]) == "foo.<myPlaceholder>.bar"
>    */
>    showOption = parts: let
> +    # If the part is a named placeholder of the form "<...>" don't escape it.
> +    # Required for compatibility with: namedAttrsOf
> +    # Can lead to misleading escaping if somebody uses literally "<...>" in their option names.
> +    # This is the trade-off to allow for named placeholders in option names.

This is pre-existing tech debt, so while this is a good opportunity to fix it before making it slightly worse, perhaps this should be done in a follow-up PR instead.
