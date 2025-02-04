From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 19:29:08 +0000
Message-ID: <376988.rc1941777285@nixpkgs.nixlore.dev>
In-Reply-To: <376988.rc1941693375@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.rc1941693375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1941777285
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -416,6 +404,18 @@ in
> [...]
> +            && (opt.hostPlatform.isDefined -> builtins.isAttrs cfg.hostPlatform -> !(cfg.hostPlatform ? parsed))
> +            && (builtins.isAttrs cfg.localSystem -> !(cfg.localSystem ? parsed))
> +            && (builtins.isAttrs cfg.crossSystem -> !(cfg.crossSystem ? parsed));
> +          message = ''
> +            Passing fully elaborated systems to `nixpkgs.localSystem`, `nixpkgs.crossSystem`, `nixpkgs.buildPlatform`
> +            or `nixpkgs.hostPlatform` will break composability of package sets in nixpkgs. For example, pkgs.pkgsStatic
> +            would not work in modules anymore.
> +          '';

Maybe this would be better off being handled by option-type checking.

E.g. create a custom `platformInputType` with some checks for blacklisted attrs and some coercion from string to attrs.

That way the platform option definitions are checked by the module system _and_ we can still normalise them to attrs to allow reading them if needed.

This could be implemented using a `platformAttrsBlacklist`. The blacklist could be used when checking option-types.

```nix
# might be simpler to use `lib.types.addCheck`
check =
  v:
  if builtins.isString v then
    true
  else if builtins.isAttrs v then
    # TODO: we could print the offending attr names here
    [ ] == builtins.filter (n: builtins.elem n platformAttrsBlacklist) (builtins.attrNames v)
  else
    false;
```

It could also be used to normalise the final value:
```nix
# could either be done in the option's `apply`, or the type's `merge` function
apply = platform: builtins.removeAttrs (lib.systems.elaborate platform) platformAttrsBlacklist;
```
