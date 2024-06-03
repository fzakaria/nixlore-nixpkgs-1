From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 12:30:41 +0000
Message-ID: <316862.rc1624378519@nixpkgs.nixlore.dev>
In-Reply-To: <316862.rc1624249768@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.rc1624249768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624378519
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -243,6 +361,35 @@ rec {
> [...]
> +    : location of the option in the configuration as a list of strings.
> +
> +      e.g. ["boot" "loader "grub" "enable"]
> +
> +    `defs`
> +    : list of definition values and locations.
> +
> +      e.g. [ { file = "/foo.nix"; value = 1; } { file = "/bar.nix"; value = 2 } ]

I'd not move the documentation that is for this function into another place can we view it as a low level documentation? Maybe some Disclaimer: 

> This function is used as the default merge behavior in mkOptionType you should usually not need to use it yourself.

Currently most people see the following and i've not touched anything there.

```nix 
# lib/types.nix
  /**
  
  */
  mkOptionType =
    {
    ...
    , # Merge a list of definitions together into a single value.
      # This function is called with two arguments: the location of
      # the option in the configuration as a list of strings
      # (e.g. ["boot" "loader "grub" "enable"]), and a list of
      # definition values and locations (e.g. [ { file = "/foo.nix";
      # value = 1; } { file = "/bar.nix"; value = 2 } ]).
      merge ? mergeDefaultOption
```

Since `mergeDefaultOption` is the default  merge function we should describe its behavior here.
And we should describe the interface at the `mkOptionType` level. (Also place a link pointing here that explains the default merge behavior)

I'll also refactor the `/lib/types.nix` at a later point, so this comes together nicely.


Maybe I should add a concrete usage example:

```
    myType = mkOptionType {
      name = "myType";
      merge = mergeDefaultOption;
    };
```
