From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPackageOption: add defaultText option
Date: Mon, 10 Feb 2025 15:13:12 +0000
Message-ID: <375424.rc1949288548@nixpkgs.nixlore.dev>
In-Reply-To: <375424.patch.27f79a9daa9c@nixpkgs.nixlore.dev>
References: <375424@nixpkgs.nixlore.dev> <375424.patch.27f79a9daa9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375424#discussion_r1949288548
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -311,29 +311,30 @@ rec {
> [...]
>        }:
>        let
> -        name' = if isList name then last name else name;
> -        default' = if isList default then default else [ default ];
> -        defaultText = concatStringsSep "." default';
> -        defaultValue = attrByPath default'
> -          (throw "${defaultText} cannot be found in ${pkgsText}") pkgs;
> +        name' = if lib.isList name then lib.last name else name;

I'd not change this if not required. This adds unnecessary noise to the PR.
```suggestion
        name' = if isList name then last name else name;
```

Same for all other instances
