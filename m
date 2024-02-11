From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.envvars: init
Date: Sun, 11 Feb 2024 23:41:10 +0000
Message-ID: <287633.rc1485690445@nixpkgs.nixlore.dev>
In-Reply-To: <287633.patch.2424bb7de8ef@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev> <287633.patch.2424bb7de8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633#discussion_r1485690445
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -473,4 +473,56 @@ rec {
> [...]
> +  envvars = {
> +    export ? false
> +  , listToStringSep ? ","
> +  , listToStringFn ? lib.concatStringsSep listToStringSep
> +  , boolToStringFn ? lib.boolToString
> +  }: {
> +    type = with lib.types; let
> +      unescapedType = addCheck (attrsOf str) (attrs: (lib.attrNames attrs) == [ "_type" "value" ] && attrs._type == "unescaped");

I'd rather not rely on `oneOf`, `addCheck` and `attrsOf` to make sure that `.value` is a string. How about this instead:

```suggestion
      unescapedType =
        addCheck raw (attrs:
          attrs ? _type
          && attrs._type == "unescaped"
          && attrs ? value
          && isString attrs.value
        );
```
