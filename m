From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Sat, 28 Sep 2024 09:58:11 +0000
Message-ID: <344216.rc1779456504@nixpkgs.nixlore.dev>
In-Reply-To: <344216.rc1779443655@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev> <344216.rc1779443655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1779456504
X-GitHub-Login: hsjobeki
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

I'd prefer to do this in a follow up PR if you are okay with it. Should i remove the changes from this one?
