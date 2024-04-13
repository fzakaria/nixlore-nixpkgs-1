From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sat, 13 Apr 2024 14:22:49 +0000
Message-ID: <302136.rc1564061962@nixpkgs.nixlore.dev>
In-Reply-To: <302136.patch.7531099464e3@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.patch.7531099464e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1564061962
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,387 @@
> [...]
> +  '';
> +
> +  settingsFormat = pkgs.formats.keyValue {
> +    mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
> +      mkValueString = v: with builtins;
> +        if isInt             v then toString v
> +        else if isString     v then "\"${v}\""
> +        else if true  ==     v then "True"

```suggestion
        else if isBool       v lib.boolToString v
```
