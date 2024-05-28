From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 28 May 2024 10:22:30 +0000
Message-ID: <287923.c2134864835@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2134864835
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like `serverConfig` isn't able to handle >4 levels of nesting. I'm getting this error:
> > ```
> > error: evaluation aborted with the following error message: 'generators.mkValueStringDefault: attrsets not supported: {
> >    CategorySavePathChanged = false;
> >    DefaultSavePathChanged = false;
> >  }'
> > ```
>
> I haven't tested this yet (rebuilding my system would take a while), but I'm fairly certain something like the following patch should work:
>
> ```diff
> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> index 1cf5586ace8e..2e9ffe879619 100644
> --- a/nixos/modules/services/torrent/qbittorrent.nix
> +++ b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -7,7 +7,7 @@
>  }:
>  let
>    cfg = config.services.qbittorrent;
> -  inherit (builtins) concatStringsSep isAttrs;
> +  inherit (builtins) concatStringsSep isAttrs isString;
>    inherit (lib)
>      literalExpression
>      getExe
> @@ -16,8 +16,9 @@ let
>      mkPackageOption
>      mkIf
>      maintainers
> -    mapAttrsToList
>      escape
> +    collect
> +    mapAttrsRecursive
>      ;
>    inherit (lib.types)
>      str
> @@ -31,14 +32,18 @@ let
>      mkKeyValue =
>        let
>          sep = "=";
>        in
>        k: v:
> -      if isAttrs v then
> -        concatStringsSep "\n" (
> -          mapAttrsToList (k2: v2: "${escape [ sep ] "${k}\\${k2}"}${sep}${mkValueStringDefault { } v2}") v
> -        )
> -      else
> -        mkKeyValueDefault { } sep k v;
> +        if isAttrs v then
> +          concatStringsSep "\n"
> +            (
> +              collect
> +                isString
> +                (mapAttrsRecursive (path: value: "${escape [ sep ] (concatStringsSep "\\" path)}${sep}${mkValueStringDefault {} value}"))
> +            )
> +        else
> +          mkKeyValueDefault { } sep k v;
>    };
>  in
>  {
> ```
>
> This uses [`mapAttrsRecusive`](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.attrsets.mapAttrsRecursive) to replace every leaf of the attrset with its proper key value string and then uses [`collect`](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.attrsets.collect) to flatten out this nested attrset of strings into a flat list.

this doesnt work in my (limited) testing, see.
text.nix
```nix
with import <nixpkgs> {};
let
  inherit (builtins) concatStringsSep isAttrs isString;
  inherit (lib)
    collect
    mapAttrsRecursive
    escape
    ;
  inherit (lib.generators) toINI mkKeyValueDefault mkValueStringDefault;
  gendeepINI = toINI {
    mkKeyValue =
      let
        sep = "=";
      in
      k: v:
        if isAttrs v then
          concatStringsSep "\n"
            (
              collect
                isString
                (mapAttrsRecursive (path: value: "${escape [ sep ] (concatStringsSep "\\" path)}${sep}${mkValueStringDefault {} value}"))
            )
        else
          mkKeyValueDefault { } sep k v;
  };
in
  gendeepINI {
    one = {
      two = {
        three = {
          four = {
            five = "foo";
          };
        };
      };
    };
  }
  ```
  `echo -e $(nix-instantiate --eval -E "$(cat test.nix)")`
  gives
  ```
  "[one]

"
```
