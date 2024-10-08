From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Tue, 08 Oct 2024 11:24:15 +0000
Message-ID: <334680.rc1791694934@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r1791694934
X-GitHub-Login: roberth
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

This is a weird one. It could work like the type `emptyValue`, and work like `lazyAttrsOf` here - a trade-off between omitting the attribute entirely, as one may expect, or avoiding infinite recursions, as one may expect.

`attrsOf` behavior: omit attribute when value is `mkIf false`. Infinite recursion for defs like `settings = mkIf cfg.settings.foo { bar = "bar"; }`

`lazyAttrsOf` behavior: keep the attribute even if `mkIf false`, but insert an empty value, or throw.
