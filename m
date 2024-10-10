From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Thu, 10 Oct 2024 20:33:10 +0000
Message-ID: <334680.rc1796061786@nixpkgs.nixlore.dev>
In-Reply-To: <334680.rc1791694934@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.rc1791694934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r1796061786
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,124 @@
> [...]
> +            builtins.addErrorContext
> +              "while evaluating the optional field `${fieldName}' of option `${showOption loc}'"
> +              (
> +                let
> +                  opt = mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
> +                    data.${fieldName} or [ ]
> +                    # TODO: surely defaults make no sense for optional fields?
> +                    # And doesn't mergeDefinitions do this internally, anyway?

It sounds like we need a lazy and non-lazy mode for record types, since its users may wish for either behaviour.

In nixvim, for instance, we probably want the non-lazy behaviour where optional fields are _not_ present in the resulting attrs.

This is because we usually want to be able to recursively map the attrs into a lua table using our version of `lib.generators.toLua`.

I guess we could have our `toLua` generator wrap recursion in `tryEval` and not render anything that throws, but that seems like an overly large hammer for this issue.
